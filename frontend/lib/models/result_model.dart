class ResultModel {
  final String disease;
  final double confidence;
  final String imagePath;
  final DateTime time;

  ResultModel({
    required this.disease,
    required this.confidence,
    required this.imagePath,
    required this.time,
  });
}
