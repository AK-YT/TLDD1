import 'dart:io';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

// ============================================================
// MODEL FACTS (verified by binary analysis of tf_lite_model.tflite)
//   Architecture : Custom CNN (Conv2D x3 + MaxPool + Dense)
//   Input shape  : [1, 128, 128, 3]  float32
//   Resize       : Built-in ResizeBilinear  -> accepts any input size
//   Rescaling    : NONE  -> pass raw pixels 0-255, do NOT normalise
//   Output shape : [1, 10]  raw logits  -> apply softmax in Dart
//   Softmax      : NOT in model  -> must apply here
//   Classes      : 10 (Leaf_Miner is NOT in this model)
// ============================================================

// ---- HSV conversion (isolate-safe, no Flutter imports) -----
List<double> _rgbToHsv(int r, int g, int b) {
  final rf = r / 255.0, gf = g / 255.0, bf = b / 255.0;
  final cMax = rf > gf ? (rf > bf ? rf : bf) : (gf > bf ? gf : bf);
  final cMin = rf < gf ? (rf < bf ? rf : bf) : (gf < bf ? gf : bf);
  final delta = cMax - cMin;
  double h = 0.0;
  if (delta > 0.0001) {
    if (cMax == rf)      h = 60.0 * (((gf - bf) / delta) % 6);
    else if (cMax == gf) h = 60.0 * (((bf - rf) / delta) + 2);
    else                 h = 60.0 * (((rf - gf) / delta) + 4);
    if (h < 0) h += 360;
  }
  return [h, cMax < 0.0001 ? 0.0 : delta / cMax, cMax];
}

// ---- Pixel classifiers --------------------------------------

// Strict green leaf pixel (excludes skin, wood, walls)
bool _isTrueGreen(double h, double s, double v) {
  return h >= 65 && h <= 155 && s >= 0.18 && v >= 0.08 && v <= 0.95;
}

// Diseased/yellowed/brown leaf tissue
bool _isDiseased(double h, double s, double v) {
  if (v < 0.08 || v > 0.96) return false;
  if (s < 0.10) return false;
  final yellow = h >= 38 && h < 68  && s >= 0.22 && v >= 0.20;
  final brown  = h >= 8  && h <= 42 && s >= 0.20 && s <= 0.78 && v >= 0.12 && v <= 0.78;
  final red    = (h <= 15 || h >= 345) && s >= 0.25 && v >= 0.15 && v <= 0.85;
  return yellow || brown || red;
}

// Human skin tone detector
bool _isSkin(double h, double s, double v) {
  return h >= 0 && h <= 35 && s >= 0.12 && s <= 0.65 && v >= 0.32 && v <= 0.96;
}

// ---- Background isolate entry point -------------------------
void _preprocessIsolate(List<dynamic> args) {
  final sendPort  = args[0] as SendPort;
  final imagePath = args[1] as String;
  const thumbSize = 96;   // larger thumb for better leaf analysis
  const imageSize = 224;  // model resizes internally to 128

  try {
    final bytes = File(imagePath).readAsBytesSync();
    final image = img.decodeImage(bytes);
    if (image == null) throw Exception('Cannot decode image');

    final thumb = img.copyResize(image, width: thumbSize, height: thumbSize);

    int greenPx  = 0;   // strict green pixels
    int leafPx   = 0;   // green + diseased tissue
    int skinPx   = 0;   // skin-tone pixels
    int totalPx  = thumbSize * thumbSize;

    // Channel sums for saturation check
    double totalSat = 0.0;
    // Variance tracking for texture check
    List<int> rVals = [], gVals = [], bVals = [];

    for (int y = 0; y < thumbSize; y++) {
      for (int x = 0; x < thumbSize; x++) {
        final p   = thumb.getPixel(x, y);
        final r   = p.r.toInt();
        final g   = p.g.toInt();
        final b   = p.b.toInt();
        final hsv = _rgbToHsv(r, g, b);

        totalSat += hsv[1];
        rVals.add(r); gVals.add(g); bVals.add(b);

        if (_isTrueGreen(hsv[0], hsv[1], hsv[2])) {
          greenPx++;
          leafPx++;
        } else if (_isDiseased(hsv[0], hsv[1], hsv[2])) {
          leafPx++;
        }
        if (_isSkin(hsv[0], hsv[1], hsv[2])) skinPx++;
      }
    }

    final greenRatio = greenPx  / totalPx;
    final leafRatio  = leafPx   / totalPx;
    final skinRatio  = skinPx   / totalPx;
    final avgSat     = totalSat / totalPx;

    // ---- Variance (texture check) ---------------------------
    double meanR = rVals.fold(0, (a, b) => a + b) / totalPx;
    double meanG = gVals.fold(0, (a, b) => a + b) / totalPx;
    double varR  = rVals.fold(0.0, (a, v) => a + (v - meanR) * (v - meanR)) / totalPx;
    double varG  = gVals.fold(0.0, (a, v) => a + (v - meanG) * (v - meanG)) / totalPx;
    double avgVar = (varR + varG) / 2.0;

    // ---- Leaf gate rules ------------------------------------
    // RULE 1: Must have true green OR significant leaf-coloured tissue
    final hasGreen = greenRatio >= 0.10;
    final hasLeaf  = leafRatio  >= 0.22;
    final enoughLeafColor = hasGreen || hasLeaf;

    // RULE 2: Must not be dominated by skin tone
    final notSkin = skinRatio < 0.30;

    // RULE 3: Must have some colour saturation (not white wall/paper)
    final notFlat = avgSat >= 0.10;

    // RULE 4: Must have texture (not solid colour)
    final hasTexture = avgVar >= 200.0;

    final isLeaf = enoughLeafColor && notSkin && notFlat && hasTexture;

    if (!isLeaf) {
      sendPort.send({
        'isLeaf'     : false,
        'greenRatio' : greenRatio,
        'leafRatio'  : leafRatio,
        'skinRatio'  : skinRatio,
        'avgSat'     : avgSat,
        'avgVar'     : avgVar,
        'pixels'     : null,
        'error'      : null,
      });
      return;
    }

    // ---- Build float32 pixel buffer  (raw 0-255, no normalisation) --
    final resized = img.copyResize(
      image,
      width: imageSize, height: imageSize,
      interpolation: img.Interpolation.linear,
    );
    final pixels = Float32List(imageSize * imageSize * 3);
    int idx = 0;
    for (int y = 0; y < imageSize; y++) {
      for (int x = 0; x < imageSize; x++) {
        final p = resized.getPixel(x, y);
        pixels[idx++] = p.r.toDouble();
        pixels[idx++] = p.g.toDouble();
        pixels[idx++] = p.b.toDouble();
      }
    }

    sendPort.send({
      'isLeaf'     : true,
      'greenRatio' : greenRatio,
      'leafRatio'  : leafRatio,
      'skinRatio'  : skinRatio,
      'avgSat'     : avgSat,
      'avgVar'     : avgVar,
      'pixels'     : pixels,
      'error'      : null,
    });
  } catch (e) {
    sendPort.send({
      'isLeaf'     : false,
      'greenRatio' : 0.0,
      'leafRatio'  : 0.0,
      'skinRatio'  : 0.0,
      'avgSat'     : 0.0,
      'avgVar'     : 0.0,
      'pixels'     : null,
      'error'      : e.toString(),
    });
  }
}

// ---- Math helpers -------------------------------------------
List<double> _softmax(List<double> logits) {
  if (logits.isEmpty) return [];
  final m    = logits.reduce(max);
  final exps = logits.map((v) => exp(v - m)).toList();
  final s    = exps.reduce((a, b) => a + b);
  return exps.map((e) => e / s).toList();
}

double _entropy(List<double> probs) {
  final n = probs.length;
  if (n <= 1) return 0.0;
  double e = 0.0;
  for (final p in probs) { if (p > 1e-9) e -= p * log(p); }
  return e / log(n.toDouble());
}

// ---- Typed result -------------------------------------------
class PredictionResult {
  final String label;
  final double confidence;
  final bool   isNotLeaf;
  final bool   isUncertain;
  final bool   isError;
  final Map<String, double> allScores;
  final String? details;

  const PredictionResult({
    required this.label,
    required this.confidence,
    this.isNotLeaf   = false,
    this.isUncertain = false,
    this.isError     = false,
    this.allScores   = const {},
    this.details,
  });

  bool get isHealthy  => label == 'Tomato_healthy' && !isNotLeaf && !isUncertain;
  bool get isDiseased => !isNotLeaf && !isUncertain && !isError && !isHealthy;

  @override
  String toString() =>
      'PredictionResult(label=$label, conf=${confidence.toStringAsFixed(1)}%, '
      'notLeaf=$isNotLeaf, uncertain=$isUncertain, error=$isError)';
}

// ---- Main service -------------------------------------------
class TFLiteService {
  Interpreter?        _interpreter;
  IsolateInterpreter? _isolateInterpreter;
  List<String>        _labels     = [];
  bool                _ready      = false;
  int                 _outputSize = 10;

  // Thresholds
  static const double _confThreshold    = 55.0;  // min confidence %
  static const double _entropyThreshold = 0.62;  // max entropy
  static const double _marginThreshold  = 10.0;  // min top1-top2 gap %

  static const bool _debug     = true;
  static const int  _imageSize = 224; // model resizes to 128 internally

  // ---- Load -------------------------------------------------
  Future<void> loadModel() async {
    if (_ready) return;
    try {
      _interpreter = await Interpreter.fromAsset(
        'assets/model/tf_lite_model.tflite',
        options: InterpreterOptions()..threads = 4,
      );
      _outputSize = _interpreter!.getOutputTensor(0).shape.last;
      _isolateInterpreter = await IsolateInterpreter.create(
          address: _interpreter!.address);

      final raw = await rootBundle.loadString('assets/labels/labels.txt');
      _labels = raw
          .split('\n')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();

      if (_labels.length != _outputSize) {
        throw Exception(
          'Label count (${_labels.length}) != model outputs ($_outputSize). '
          'Check labels.txt.',
        );
      }

      _ready = true;
      _log('Ready -- outputSize=$_outputSize  labels=${_labels.length}');
    } catch (e) {
      _log('loadModel error: $e');
      rethrow;
    }
  }

  // ---- Preprocess -------------------------------------------
  Future<Map<String, dynamic>> _preprocess(File imageFile) async {
    final rp  = ReceivePort();
    final iso = await Isolate.spawn(
      _preprocessIsolate,
      [rp.sendPort, imageFile.path],
      errorsAreFatal: false,
    );
    final result = await rp.first as Map<String, dynamic>;
    rp.close();
    iso.kill();
    return result;
  }

  // ---- Predict ----------------------------------------------
  Future<PredictionResult> predict(File imageFile) async {
    await loadModel();
    try {
      final prep = await _preprocess(imageFile);

      if (prep['error'] != null) {
        return PredictionResult(
          label: 'Error', confidence: 0.0,
          isError: true, details: prep['error'] as String,
        );
      }

      if (!(prep['isLeaf'] as bool)) {
        final gr  = ((prep['greenRatio'] as double) * 100).toStringAsFixed(1);
        final lr  = ((prep['leafRatio']  as double) * 100).toStringAsFixed(1);
        final sk  = ((prep['skinRatio']  as double) * 100).toStringAsFixed(1);
        final sat = ((prep['avgSat']     as double) * 100).toStringAsFixed(1);
        final vr  = (prep['avgVar']      as double).toStringAsFixed(0);
        _log('Not a leaf -- green:$gr% leaf:$lr% skin:$sk% sat:$sat% var:$vr');

        // Build a helpful reason
        String reason = 'Image does not appear to be a tomato leaf.';
        final skinR = prep['skinRatio'] as double;
        final leafR = prep['leafRatio'] as double;
        final avgV  = prep['avgVar']    as double;
        if (skinR >= 0.30) {
          reason = 'No leaf detected . Please photograph a tomato leaf.';
        } else if (leafR < 0.10) {
          reason = 'Not enough leaf-like colour detected. '
              'Make sure the leaf fills most of the frame.';
        } else if (avgV < 200) {
          reason = 'Image appears too uniform. '
              'Use natural lighting and photograph a real leaf.';
        }

        return PredictionResult(
          label: 'Not a Tomato Leaf', confidence: 0.0,
          isNotLeaf: true, details: reason,
        );
      }

      final pixels = prep['pixels'] as Float32List;

      // Run inference
      final input  = pixels.reshape([1, _imageSize, _imageSize, 3]);
      final output = List.generate(1, (_) => List<double>.filled(_outputSize, 0.0));
      await _isolateInterpreter!.run(input, output);

      final rawScores = output[0];

      // Softmax (model has no internal softmax)
      final rawSum = rawScores.fold(0.0, (a, b) => a + b);
      final probs  = (rawSum > 0.98 && rawSum < 1.02)
          ? rawScores
          : _softmax(rawScores);

      // Sort descending
      final sorted = List.generate(_labels.length, (i) => i)
        ..sort((a, b) => probs[b].compareTo(probs[a]));

      final bestIdx    = sorted[0];
      final secondIdx  = sorted.length > 1 ? sorted[1] : -1;
      final confidence = probs[bestIdx] * 100;
      final margin     = confidence - (secondIdx >= 0 ? probs[secondIdx] * 100 : 0.0);
      final entropy    = _entropy(probs);

      final allScores = {
        for (int i = 0; i < _labels.length; i++) _labels[i]: probs[i] * 100,
      };

      if (_debug) _printDebug(probs, sorted, confidence, entropy, margin);

      // Uncertainty gates
      final lowConf  = confidence < _confThreshold;
      final highEnt  = entropy    > _entropyThreshold;
      final tooClose = margin     < _marginThreshold;

      if (lowConf || highEnt || tooClose) {
        String reason = 'Low confidence (${confidence.toStringAsFixed(1)}%)';
        if (highEnt)          reason = 'Ambiguous image -- scores too spread out';
        if (tooClose && !lowConf) {
          reason = 'Too close to call between '
              '${_labels[bestIdx]} and '
              '${secondIdx >= 0 ? _labels[secondIdx] : "?"}';
        }
        _log('Uncertain: $reason');
        return PredictionResult(
          label: _labels[bestIdx], confidence: confidence,
          isUncertain: true, allScores: allScores,
          details: '$reason -- retake with better lighting and closer crop.',
        );
      }

      return PredictionResult(
        label: _labels[bestIdx],
        confidence: confidence,
        allScores: allScores,
      );
    } catch (e, st) {
      _log('predict error: $e\n$st');
      return PredictionResult(
        label: 'Error', confidence: 0.0,
        isError: true, details: e.toString(),
      );
    }
  }

  // ---- Debug ------------------------------------------------
  void _log(String msg) { if (_debug) print('[TFLiteService] $msg'); }

  void _printDebug(List<double> probs, List<int> sorted,
      double topConf, double entropy, double margin) {
    final buf = StringBuffer();
    buf.writeln('\n-- Inference ------------------------------------------');
    for (final i in sorted) {
      final pct = probs[i] * 100;
      final bar = '#' * (pct / 2.5).round().clamp(0, 40);
      buf.writeln('  [${i.toString().padLeft(2)}] '
          '${_labels[i].padRight(38)} '
          '${pct.toStringAsFixed(2).padLeft(6)}%  $bar');
    }
    buf.writeln('  Winner  : ${_labels[sorted[0]]} (${topConf.toStringAsFixed(2)}%)');
    buf.writeln('  Entropy : ${entropy.toStringAsFixed(3)} (limit $_entropyThreshold)');
    buf.writeln('  Margin  : ${margin.toStringAsFixed(2)}% (limit $_marginThreshold%)');
    buf.writeln('-------------------------------------------------------\n');
    print(buf.toString());
  }

  // ---- Accessors --------------------------------------------
  List<String> getLabels() => List.unmodifiable(_labels);
  int  getNumClasses()     => _labels.length;
  bool get isReady         => _ready;

  // ---- Dispose ----------------------------------------------
  void dispose() {
    _isolateInterpreter?.close();
    _interpreter?.close();
    _isolateInterpreter = null;
    _interpreter        = null;
    _ready              = false;
  }
}