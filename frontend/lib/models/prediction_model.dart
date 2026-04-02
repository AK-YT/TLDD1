class PredictionModel {
  final String label;
  final double confidence;

  PredictionModel({required this.label, required this.confidence});

  @override
  String toString() {
    return 'PredictionModel(label: $label, confidence: $confidence)';
  }
}
