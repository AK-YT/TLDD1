String mapType(String disease) {
  final d = disease.toLowerCase();

  if (d.contains('healthy')) return 'HEALTHY';
  if (d.contains('bacterial')) return 'BACTERIAL';

  if (d.contains('blight') ||
      d.contains('mold') ||
      d.contains('spot') ||
      d.contains('mildew') ||
      d.contains('miner') ||      // ✅ ADD THIS
      d.contains('leaf miner') || // ✅ ADD THIS
      d.contains('leaf_miner')) { // ✅ ADD THIS
    return 'FUNGAL';              // or 'PEST' if you want later
  }

  return 'UNKNOWN';
}

String mapSeverity(String disease, double confidence) {
  if (disease == 'Healthy') return 'NONE';

  if (confidence >= 85) return 'HIGH';
  if (confidence >= 65) return 'MEDIUM';
  return 'LOW';
}