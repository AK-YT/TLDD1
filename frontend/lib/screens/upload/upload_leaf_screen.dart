import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:project/core/app_state.dart';
import 'package:project/utils/scan_mapper.dart';

import '../../services/auth_service.dart';
import '../../services/image_picker_service.dart';
import '../../services/tflite_service.dart';
import '../../models/result_model.dart';
import '../result/result_screen.dart';
import '../login and reg/login.dart';

class UploadLeafScreen extends StatefulWidget {
  const UploadLeafScreen({super.key});

  @override
  State<UploadLeafScreen> createState() => _UploadLeafScreenState();
}

class _UploadLeafScreenState extends State<UploadLeafScreen> {
  final ImagePickerService _pickerService = ImagePickerService();
  final TFLiteService _tfliteService = TFLiteService();

  bool _isLoading = false;
  String _loadingMessage = 'Analyzing leaf...';

  @override
  void initState() {
    super.initState();
    _tfliteService.loadModel().catchError((e) => print('Preload error: $e'));
  }

  @override
  void dispose() {
    _tfliteService.dispose();
    super.dispose();
  }

  bool _checkLogin() {
    if (!AppState.instance.isLoggedIn.value) {
      _showLoginDialog();
      return false;
    }
    return true;
  }

  void _showLoginDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF0E3B2E).withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.lock_outline, color: Color(0xFF0E3B2E), size: 36),
              ),
              const SizedBox(height: 16),
              const Text(
                'Login Required',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF0E3B2E)),
              ),
              const SizedBox(height: 8),
              const Text(
                'You need to be logged in to scan tomato leaves and detect diseases.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: Colors.black54, height: 1.5),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LoginScreen(
                          onLoginSuccess: () => Navigator.pop(context),
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0E3B2E),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.login, color: Colors.white, size: 18),
                      SizedBox(width: 8),
                      Text('GO TO LOGIN', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, letterSpacing: 1)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(ctx),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text('Cancel', style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveScanToBackend({required String disease, required double confidence}) async {
    final uid = AuthService.userId;
    final token = AuthService.token;
    if (uid == null || uid.trim().isEmpty) return;

    final uri = Uri.parse('${AuthService.baseUrl}/scan/save');
    final body = {
      "userId": uid,
      "disease": disease,
      "confidence": confidence,
      "type": mapType(disease),
      "severity": mapSeverity(disease, confidence),
    };

    try {
      final res = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
        },
        body: jsonEncode(body),
      );
      if (res.statusCode < 200 || res.statusCode >= 300) {
        print('saveScanToBackend failed: ${res.statusCode}');
      }
    } catch (e) {
      print('saveScanToBackend error: $e');
    }
  }

  void _navigateToResult({required File image, required String disease, required double confidence}) {
    _saveScanToBackend(disease: disease, confidence: confidence);
    final result = ResultModel(disease: disease, confidence: confidence, imagePath: image.path, time: DateTime.now());
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResultScreen(imagePath: result.imagePath, disease: result.disease, confidence: result.confidence),
      ),
    );
  }

  Future<void> _processImage(File image) async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _loadingMessage = 'Preparing image...';
    });

    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    setState(() => _loadingMessage = 'Analyzing leaf...');

    try {
      final PredictionResult prediction = await _tfliteService.predict(image);
      if (!mounted) return;

      // Not a leaf
      if (prediction.isNotLeaf) {
        setState(() => _isLoading = false);
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Row(
              children: const [
                Icon(Icons.warning_amber_rounded, color: Colors.orange),
                SizedBox(width: 8),
                Text('Invalid Image', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              ],
            ),
            content: Text(
              prediction.details ?? 'This does not appear to be a tomato leaf.\n\nPlease upload a clear, close-up photo of a tomato leaf for accurate disease detection.',
              style: const TextStyle(fontSize: 13, height: 1.5),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('OK', style: TextStyle(color: Color(0xFF0E3B2E), fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        );
        return;
      }

      // Uncertain
      if (prediction.isUncertain) {
        setState(() => _isLoading = false);
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Row(
              children: const [
                Icon(Icons.help_outline_rounded, color: Color(0xFF2E8B84)),
                SizedBox(width: 8),
                Text('Uncertain Result', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  prediction.details ?? 'The model is not confident enough. Please retake with better lighting and focus.',
                  style: const TextStyle(fontSize: 13, height: 1.5),
                ),
                const SizedBox(height: 12),
                Text(
                  'Best guess: ${prediction.label} (${prediction.confidence.toStringAsFixed(1)}%)',
                  style: const TextStyle(fontSize: 12, color: Colors.black54, fontStyle: FontStyle.italic),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Try Again', style: TextStyle(color: Color(0xFF0E3B2E), fontWeight: FontWeight.w700)),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  _navigateToResult(image: image, disease: prediction.label, confidence: prediction.confidence);
                },
                child: const Text('View Anyway', style: TextStyle(color: Colors.black45)),
              ),
            ],
          ),
        );
        return;
      }

      // Error
      if (prediction.isError) {
        setState(() => _isLoading = false);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${prediction.details ?? "Unknown error"}'), backgroundColor: Colors.red.shade700),
        );
        return;
      }

      // Success
      _navigateToResult(image: image, disease: prediction.label, confidence: prediction.confidence);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unexpected error: $e'), backgroundColor: Colors.red.shade700),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _loadingMessage = 'Analyzing leaf...';
        });
      }
    }
  }

  Future<void> _pickFromCamera() async {
    if (!_checkLogin()) return;
    final image = await _pickerService.pickFromCamera();
    if (image != null) await _processImage(image);
  }

  Future<void> _pickFromGallery() async {
    if (!_checkLogin()) return;
    final image = await _pickerService.pickFromGallery();
    if (image != null) await _processImage(image);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F2),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 48, 20, 28),
              decoration: const BoxDecoration(
                color: Color(0xFF0E3B2E),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Icon(Icons.eco, color: Colors.white, size: 34),
                  const SizedBox(height: 10),
                  const Text(
                    'SCAN TOMATO LEAF',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700, letterSpacing: 1),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'UPLOAD OR CAPTURE A LEAF IMAGE',
                    style: TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 1.2),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Login warning banner
            ValueListenableBuilder<bool>(
              valueListenable: AppState.instance.isLoggedIn,
              builder: (context, loggedIn, _) {
                if (loggedIn) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF3E0),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFF57C00), width: 1),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.warning_amber_outlined, color: Color(0xFFF57C00), size: 18),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            'Login required to scan leaves',
                            style: TextStyle(fontSize: 12, color: Color(0xFFF57C00), fontWeight: FontWeight.w600),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => LoginScreen(onLoginSuccess: () => Navigator.pop(context)),
                            ),
                          ),
                          child: const Text(
                            'Login',
                            style: TextStyle(fontSize: 12, color: Color(0xFF0E3B2E), fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),
            const Icon(Icons.camera_alt, size: 90, color: Color(0xFF2E8B84)),
            const SizedBox(height: 18),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                'Capture or upload a clear image of a tomato leaf to detect diseases accurately.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, height: 1.4, color: Colors.black87),
              ),
            ),

            const SizedBox(height: 34),

            // Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _isLoading
                  ? Column(
                      children: [
                        const CircularProgressIndicator(color: Color(0xFF2E8B84)),
                        const SizedBox(height: 16),
                        Text(_loadingMessage, style: const TextStyle(fontSize: 13, color: Colors.black54)),
                      ],
                    )
                  : Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2E8B84),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                              elevation: 0,
                            ),
                            icon: const Icon(Icons.camera_alt, color: Colors.white),
                            label: const Text('Capture Leaf Image', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white)),
                            onPressed: _pickFromCamera,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color(0xFF2E8B84), width: 1.5),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                            icon: const Icon(Icons.photo_library_outlined, color: Color(0xFF2E8B84)),
                            label: const Text('Upload from Gallery', style: TextStyle(color: Color(0xFF2E8B84), fontWeight: FontWeight.w600)),
                            onPressed: _pickFromGallery,
                          ),
                        ),
                      ],
                    ),
            ),

            const SizedBox(height: 28),

            // Tip card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 2)),
                  ],
                ),
                child: Row(
                  children: const [
                    Icon(Icons.info_outline, size: 18, color: Color(0xFF2E8B84)),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'For best results, use good lighting and avoid blurry or shadowed leaves.',
                        style: TextStyle(fontSize: 12, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}