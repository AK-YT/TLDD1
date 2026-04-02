// import 'dart:io';
// import 'package:flutter/material.dart';

// class ResultScreen extends StatelessWidget {
//   final String imagePath;
//   final String disease;
//   final double confidence;
//   final Map<String, dynamic>? allScores; // Optional: all prediction scores

//   const ResultScreen({
//     super.key,
//     required this.imagePath,
//     required this.disease,
//     required this.confidence,
//     this.allScores,
//   });

//   /// Get color based on confidence level
//   Color _getConfidenceColor() {
//     if (confidence < 40) return Colors.red;
//     if (confidence < 60) return Colors.orange;
//     if (confidence < 80) return Colors.amber;
//     return const Color(0xFF2E8B84);
//   }

//   /// Get confidence level description
//   String _getConfidenceDescription() {
//     if (confidence < 40) return 'Low confidence - Consider retaking photo';
//     if (confidence < 60) return 'Moderate confidence prediction';
//     if (confidence < 80) return 'Good confidence prediction';
//     return 'High confidence prediction';
//   }

//   /// Get disease description and recommendations
//   String _getDiseaseDescription(String label) {
//     const descriptions = {
//       'Bacterial Spot':
//           'Caused by Xanthomonas bacteria. Appears as dark, water-soaked spots. Use copper-based fungicides and improve water management.',
//       'Early Blight':
//           'Fungal disease affecting lower leaves first. Causes brown spots with concentric rings. Remove infected leaves and improve air circulation.',
//       'Late Blight':
//           'Highly destructive fungal disease causing rapid leaf and fruit rot. Critical to treat immediately with appropriate fungicides.',
//       'Leaf Mold':
//           'Fungal disease favoring humid conditions. Causes yellow patches on upper leaf surface. Improve ventilation and reduce humidity.',
//       'Septoria Leaf Spot':
//           'Fungal disease with circular spots and concentric rings. Spreads through water splash. Practice good sanitation and water management.',
//       'Spider Mites':
//           'Pest causing yellow stippling on leaves. Thrives in dry conditions. Use miticides and increase humidity around plants.',
//       'Target Spot':
//           'Fungal disease with distinctive concentric ring patterns. Remove affected leaves and apply appropriate fungicides.',
//       'Tomato Mosaic Virus':
//           'Viral disease causing mottling and leaf distortion. Spread by contact. No cure - focus on prevention and removing infected plants.',
//       'Tomato Yellow Leaf Curl Virus':
//           'Viral disease causing yellowing and leaf curling. Spread by whiteflies. Use insecticides and remove infected plants.',
//       'Healthy':
//           'Plant appears healthy with no visible signs of disease. Maintain good growing practices.',
//       'Powdery Mildew':
//           'Fungal disease causing white powdery coating on leaves. Favors cool, dry conditions. Use sulfur-based fungicides and improve air flow.',
//     };

//     return descriptions[label] ??
//         'Unknown disease. Please consult an agricultural expert.';
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isMobile = MediaQuery.of(context).size.width < 600;

//     return Scaffold(
//       backgroundColor: const Color(0xFFF4F7F2),
//       body: Column(
//         children: [
//           // 🔝 HEADER
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.fromLTRB(12, 36, 20, 30),
//             decoration: const BoxDecoration(
//               color: Color(0xFF0E3B2E),
//               borderRadius: BorderRadius.only(
//                 bottomLeft: Radius.circular(28),
//                 bottomRight: Radius.circular(28),
//               ),
//             ),
//             child: Column(
//               children: [
//                 Row(
//                   children: [
//                     IconButton(
//                       icon: const Icon(
//                         Icons.arrow_back_ios_new,
//                         color: Colors.white,
//                         size: 18,
//                       ),
//                       onPressed: () => Navigator.pop(context),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 6),
//                 const Icon(Icons.eco, color: Colors.white, size: 34),
//                 const SizedBox(height: 10),
//                 const Text(
//                   'DETECTION RESULT',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 18,
//                     fontWeight: FontWeight.w700,
//                     letterSpacing: 1,
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // CONTENT AREA
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   // IMAGE
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(16),
//                     child: Image.file(
//                       File(imagePath),
//                       height: isMobile ? 200 : 300,
//                       width: double.infinity,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   const SizedBox(height: 22),

//                   // RESULT CARD (DISEASE NAME + CONFIDENCE)
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 18,
//                       vertical: 20,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(18),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.08),
//                           blurRadius: 8,
//                           offset: const Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       children: [
//                         // Disease name
//                         Text(
//                           disease,
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.w700,
//                             color: disease == 'Healthy'
//                                 ? Colors.green
//                                 : disease == 'Uncertain'
//                                 ? Colors.orange
//                                 : Colors.red,
//                           ),
//                         ),
//                         const SizedBox(height: 12),

//                         // Confidence percentage
//                         Text(
//                           'Confidence: ${confidence.toStringAsFixed(2)}%',
//                           style: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.black87,
//                           ),
//                         ),
//                         const SizedBox(height: 8),

//                         // Confidence bar
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(8),
//                           child: LinearProgressIndicator(
//                             value: confidence / 100,
//                             minHeight: 10,
//                             backgroundColor: Colors.grey.shade300,
//                             valueColor: AlwaysStoppedAnimation<Color>(
//                               _getConfidenceColor(),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 12),

//                         // Confidence description
//                         Text(
//                           _getConfidenceDescription(),
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontSize: 13,
//                             fontWeight: FontWeight.w500,
//                             color: _getConfidenceColor(),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   // DISEASE DESCRIPTION CARD
//                   if (disease != 'Error' && disease != 'Uncertain')
//                     Container(
//                       padding: const EdgeInsets.all(14),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(
//                           color: Colors.grey.shade200,
//                           width: 1,
//                         ),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Description & Recommendations:',
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w700,
//                               color: Colors.grey.shade800,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             _getDiseaseDescription(disease),
//                             style: TextStyle(
//                               fontSize: 13,
//                               color: Colors.grey.shade700,
//                               height: 1.6,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   const SizedBox(height: 20),

//                   // LOW CONFIDENCE WARNING
//                   if (confidence < 60)
//                     Container(
//                       padding: const EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         color: Colors.amber.shade50,
//                         border: Border.all(
//                           color: Colors.amber.shade300,
//                           width: 1,
//                         ),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.warning_amber_rounded,
//                             color: Colors.amber.shade700,
//                             size: 20,
//                           ),
//                           const SizedBox(width: 10),
//                           Expanded(
//                             child: Text(
//                               'Low confidence. Consider retaking the photo with better lighting and focus.',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Colors.amber.shade700,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   const SizedBox(height: 20),

//                   // ALL PREDICTIONS BREAKDOWN (Optional)
//                   if (allScores != null && allScores!.isNotEmpty)
//                     Container(
//                       padding: const EdgeInsets.all(14),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(
//                           color: Colors.grey.shade200,
//                           width: 1,
//                         ),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'All Predictions:',
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w700,
//                               color: Colors.grey.shade800,
//                             ),
//                           ),
//                           const SizedBox(height: 12),
//                           ...(allScores! as Map<String, dynamic>).entries
//                               .toList()
//                               .asMap()
//                               .entries
//                               .map((entry) {
//                                 final idx = entry.key;
//                                 final diseaseType = entry.value.key;
//                                 final score =
//                                     (entry.value.value as num).toDouble() * 100;
//                                 final isHighest =
//                                     diseaseType == disease && confidence >= 60;

//                                 return Padding(
//                                   padding: EdgeInsets.only(
//                                     bottom: idx < (allScores!.length - 1)
//                                         ? 8.0
//                                         : 0.0,
//                                   ),
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.spaceBetween,
//                                         children: [
//                                           Expanded(
//                                             child: Text(
//                                               diseaseType,
//                                               style: TextStyle(
//                                                 fontSize: 12,
//                                                 fontWeight: isHighest
//                                                     ? FontWeight.w700
//                                                     : FontWeight.w500,
//                                                 color: isHighest
//                                                     ? Colors.black
//                                                     : Colors.grey.shade600,
//                                               ),
//                                             ),
//                                           ),
//                                           Text(
//                                             '${score.toStringAsFixed(1)}%',
//                                             style: TextStyle(
//                                               fontSize: 12,
//                                               fontWeight: FontWeight.w700,
//                                               color: isHighest
//                                                   ? Colors.green
//                                                   : Colors.grey.shade600,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                       const SizedBox(height: 4),
//                                       ClipRRect(
//                                         borderRadius: BorderRadius.circular(4),
//                                         child: LinearProgressIndicator(
//                                           value: score / 100,
//                                           minHeight: 5,
//                                           backgroundColor: Colors.grey.shade300,
//                                           valueColor:
//                                               AlwaysStoppedAnimation<Color>(
//                                                 isHighest
//                                                     ? Colors.green
//                                                     : Colors.grey.shade400,
//                                               ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               })
//                               .toList(),
//                         ],
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ),

//           // BOTTOM BUTTON
//           Padding(
//             padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
//             child: SizedBox(
//               width: double.infinity,
//               height: 52,
//               child: ElevatedButton.icon(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF2E8B84),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(14),
//                   ),
//                 ),
//                 icon: const Icon(Icons.camera_alt),
//                 label: const Text(
//                   'Scan Another Leaf',
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//                 ),
//                 onPressed: () => Navigator.pop(context),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


























// import 'dart:io';
// import 'package:flutter/material.dart';

// class ResultScreen extends StatelessWidget {
//   final String imagePath;
//   final String disease;
//   final double confidence;
//   final Map<String, dynamic>? allScores;

//   const ResultScreen({
//     super.key,
//     required this.imagePath,
//     required this.disease,
//     required this.confidence,
//     this.allScores,
//   });

//   bool get _isError => disease == 'Error';
//   bool get _isInvalid =>
//       disease == 'Not a Tomato Leaf' || disease.toLowerCase().contains('not a');
//   bool get _isHealthy =>
//       disease.toLowerCase().contains('healthy') && !_isError && !_isInvalid;

//   Color _statusColor() {
//     if (_isError) return Colors.redAccent;
//     if (_isInvalid) return Colors.orange;
//     if (_isHealthy) return const Color(0xFF2E7D32);
//     return const Color(0xFFD32F2F);
//   }

//   String _statusText() {
//     if (_isError) return 'ERROR';
//     if (_isInvalid) return 'INVALID IMAGE';
//     if (_isHealthy) return 'HEALTHY';
//     return 'DISEASE DETECTED';
//   }

//   IconData _statusIcon() {
//     if (_isError) return Icons.error_outline;
//     if (_isInvalid) return Icons.warning_amber_rounded;
//     if (_isHealthy) return Icons.check_circle_outline;
//     return Icons.healing_outlined;
//   }

//   Color _confidenceColor() {
//     if (_isError) return Colors.redAccent;
//     if (_isInvalid) return Colors.orange;
//     if (confidence < 40) return Colors.red;
//     if (confidence < 60) return Colors.orange;
//     if (confidence < 80) return Colors.amber;
//     return const Color(0xFF2E8B84);
//   }

//   String _confidenceLabel() {
//     if (_isError) return 'Something went wrong';
//     if (_isInvalid) return 'Not a tomato leaf';
//     if (confidence < 40) return 'Low confidence';
//     if (confidence < 60) return 'Moderate confidence';
//     if (confidence < 80) return 'Good confidence';
//     return 'High confidence';
//   }

//   String _retakeTip() {
//     return 'Retake close-up photo in good light.\n'
//         'Keep leaf centered, avoid shadows, blur, and background objects.';
//   }

//   String _diseaseDescription(String label) {
//     const descriptions = {
//       'Bacterial Spot':
//           'Caused by Xanthomonas bacteria. Appears as dark, water-soaked spots. Improve water management and consider copper-based sprays.',
//       'Early Blight':
//           'Fungal disease starting on lower leaves. Brown spots with concentric rings. Remove infected leaves and improve airflow.',
//       'Late Blight':
//           'Very destructive. Rapid spreading patches and rot. Treat immediately and remove severely infected plants.',
//       'Leaf Mold':
//           'Favours humid conditions. Yellow patches on top with mold underneath. Improve ventilation and reduce humidity.',
//       'Septoria Leaf Spot':
//           'Small circular spots with dark borders. Spreads via water splash. Practice sanitation and avoid overhead watering.',
//       'Spider Mites':
//           'Pest causing stippling/yellowing. Thrives in dry conditions. Use miticides and increase humidity around plants.',
//       'Target Spot':
//           'Concentric ring patterns. Remove affected leaves and apply recommended fungicide if severe.',
//       'Tomato Mosaic Virus':
//           'Mottling and leaf distortion. Spreads by contact. No cure—remove infected plants and disinfect tools.',
//       'Tomato Yellow Leaf Curl Virus':
//           'Yellowing + leaf curling. Spread by whiteflies. Control insects and remove infected plants.',
//       'Healthy':
//           'Leaf appears healthy. Maintain good watering, nutrition, airflow, and pest monitoring.',
//       'Powdery Mildew':
//           'White powdery coating. Improve airflow and apply sulfur-based fungicide if needed.',
//     };

//     return descriptions[label] ??
//         'No detailed description available. Consider consulting an agricultural expert.';
//   }

//   List<MapEntry<String, double>> _topScores(int k) {
//     final m = allScores;
//     if (m == null || m.isEmpty) return [];

//     final entries = <MapEntry<String, double>>[];
//     for (final e in m.entries) {
//       final v = e.value;
//       if (v is num) entries.add(MapEntry(e.key.toString(), v.toDouble()));
//     }

//     entries.sort((a, b) => b.value.compareTo(a.value));
//     return entries.take(k).toList();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final top3 = _topScores(3);
//     final statusColor = _statusColor();

//     return Scaffold(
//       backgroundColor: const Color(0xFFF4F7F2),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Header
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.fromLTRB(12, 10, 16, 18),
//               decoration: const BoxDecoration(
//                 color: Color(0xFF0E3B2E),
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(26),
//                   bottomRight: Radius.circular(26),
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       IconButton(
//                         icon: const Icon(
//                           Icons.arrow_back_ios_new,
//                           color: Colors.white,
//                           size: 18,
//                         ),
//                         onPressed: () => Navigator.pop(context),
//                       ),
//                       const Spacer(),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 10,
//                           vertical: 6,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.white.withOpacity(0.12),
//                           borderRadius: BorderRadius.circular(999),
//                           border: Border.all(color: Colors.white24),
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             Icon(_statusIcon(), size: 16, color: statusColor),
//                             const SizedBox(width: 6),
//                             Text(
//                               _statusText(),
//                               style: TextStyle(
//                                 color: Colors.white.withOpacity(0.95),
//                                 fontWeight: FontWeight.w800,
//                                 fontSize: 12,
//                                 letterSpacing: 0.8,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 6),
//                   const Icon(Icons.eco, color: Colors.white, size: 34),
//                   const SizedBox(height: 8),
//                   const Text(
//                     'DETECTION RESULT',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w800,
//                       letterSpacing: 1,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     _confidenceLabel().toUpperCase(),
//                     style: const TextStyle(
//                       color: Colors.white60,
//                       fontSize: 11,
//                       letterSpacing: 1.4,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // Content
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
//                 child: Column(
//                   children: [
//                     // Image card
//                     Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(18),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.06),
//                             blurRadius: 10,
//                             offset: const Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       child: ClipRRect(
//                         borderRadius: BorderRadius.circular(18),
//                         child: Image.file(
//                           File(imagePath),
//                           height: 230,
//                           width: double.infinity,
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 14),

//                     // Result card
//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(18),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.05),
//                             blurRadius: 8,
//                             offset: const Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         children: [
//                           Text(
//                             disease,
//                             textAlign: TextAlign.center,
//                             style: TextStyle(
//                               fontSize: 22,
//                               fontWeight: FontWeight.w900,
//                               color: statusColor,
//                             ),
//                           ),
//                           const SizedBox(height: 10),

//                           // Confidence row
//                           Row(
//                             children: [
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 10,
//                                   vertical: 6,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: _confidenceColor().withOpacity(0.12),
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 child: Text(
//                                   'Confidence: ${confidence.toStringAsFixed(2)}%',
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w800,
//                                     color: _confidenceColor(),
//                                   ),
//                                 ),
//                               ),
//                               const Spacer(),
//                               Icon(
//                                 Icons.insights_outlined,
//                                 size: 18,
//                                 color: Colors.grey.shade500,
//                               ),
//                             ],
//                           ),

//                           const SizedBox(height: 10),

//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: LinearProgressIndicator(
//                               value: (confidence.clamp(0, 100)) / 100,
//                               minHeight: 12,
//                               backgroundColor: Colors.grey.shade200,
//                               valueColor: AlwaysStoppedAnimation<Color>(
//                                 _confidenceColor(),
//                               ),
//                             ),
//                           ),

//                           const SizedBox(height: 10),

//                           Text(
//                             _confidenceLabel(),
//                             style: TextStyle(
//                               fontSize: 13,
//                               fontWeight: FontWeight.w700,
//                               color: _confidenceColor(),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     const SizedBox(height: 14),

//                     // Tips / invalid / low confidence card
//                     if (_isInvalid || (!_isError && confidence < 60))
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.all(14),
//                         decoration: BoxDecoration(
//                           color: Colors.amber.shade50,
//                           borderRadius: BorderRadius.circular(14),
//                           border: Border.all(color: Colors.amber.shade200),
//                         ),
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Icon(
//                               Icons.lightbulb_outline,
//                               color: Colors.amber.shade800,
//                               size: 20,
//                             ),
//                             const SizedBox(width: 10),
//                             Expanded(
//                               child: Text(
//                                 _isInvalid
//                                     ? 'This photo does not look like a tomato leaf.\n\n$_retakeTip'
//                                     : 'Low confidence.\n\n$_retakeTip',
//                                 style: TextStyle(
//                                   fontSize: 12.5,
//                                   height: 1.45,
//                                   color: Colors.amber.shade900,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                     const SizedBox(height: 14),

//                     // Disease description (only if valid + not error)
//                     if (!_isError && !_isInvalid)
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.all(14),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(14),
//                           border: Border.all(color: Colors.grey.shade200),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Description & Recommendations',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w900,
//                                 color: Colors.grey.shade800,
//                               ),
//                             ),
//                             const SizedBox(height: 8),
//                             Text(
//                               _diseaseDescription(disease),
//                               style: TextStyle(
//                                 fontSize: 13,
//                                 height: 1.55,
//                                 color: Colors.grey.shade700,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),

//                     const SizedBox(height: 14),

//                     // Top predictions (optional)
//                     if (top3.isNotEmpty)
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.all(14),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(14),
//                           border: Border.all(color: Colors.grey.shade200),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Top Predictions',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w900,
//                                 color: Colors.grey.shade800,
//                               ),
//                             ),
//                             const SizedBox(height: 10),
//                             ...top3.map((e) {
//                               final name = e.key;
//                               final score = e.value; // already in percent
//                               final isWinner = name == disease;

//                               return Padding(
//                                 padding: const EdgeInsets.only(bottom: 10),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Row(
//                                       children: [
//                                         Expanded(
//                                           child: Text(
//                                             name,
//                                             style: TextStyle(
//                                               fontSize: 12.5,
//                                               fontWeight: isWinner
//                                                   ? FontWeight.w900
//                                                   : FontWeight.w600,
//                                               color: isWinner
//                                                   ? Colors.black
//                                                   : Colors.grey.shade700,
//                                             ),
//                                           ),
//                                         ),
//                                         Text(
//                                           '${score.toStringAsFixed(1)}%',
//                                           style: TextStyle(
//                                             fontSize: 12.5,
//                                             fontWeight: FontWeight.w900,
//                                             color: isWinner
//                                                 ? const Color(0xFF2E8B84)
//                                                 : Colors.grey.shade600,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     const SizedBox(height: 6),
//                                     ClipRRect(
//                                       borderRadius: BorderRadius.circular(10),
//                                       child: LinearProgressIndicator(
//                                         value: (score.clamp(0, 100)) / 100,
//                                         minHeight: 8,
//                                         backgroundColor: Colors.grey.shade200,
//                                         valueColor:
//                                             AlwaysStoppedAnimation<Color>(
//                                           isWinner
//                                               ? const Color(0xFF2E8B84)
//                                               : Colors.grey.shade400,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             }),
//                           ],
//                         ),
//                       ),

//                     const SizedBox(height: 90),
//                   ],
//                 ),
//               ),
//             ),

//             // Bottom button
//             Padding(
//               padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 54,
//                 child: ElevatedButton.icon(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF2E8B84),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                     elevation: 0,
//                   ),
//                   icon: const Icon(Icons.camera_alt, color: Colors.white),
//                   label: const Text(
//                     'Scan Another Leaf',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w800,
//                       color: Colors.white,
//                     ),
//                   ),
//                   onPressed: () => Navigator.pop(context),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }















import 'dart:io';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final String imagePath;
  final String disease;
  final double confidence;
  final Map<String, dynamic>? allScores;

  const ResultScreen({
    super.key,
    required this.imagePath,
    required this.disease,
    required this.confidence,
    this.allScores,
  });

  bool get _isError => disease == 'Error';

  bool get _isInvalid => disease == 'Not a Tomato Leaf' ||
      disease == 'Uncertain Prediction' ||
      disease.toLowerCase().contains('invalid');

  bool get _isPreliminary =>
      !_isError && !_isInvalid && confidence >= 60 && confidence < 85;

  bool get _isHealthy =>
      disease.toLowerCase().contains('healthy') && !_isError && !_isInvalid;

  Color _statusColor() {
    if (_isError) return Colors.redAccent;
    if (_isInvalid) return Colors.orange;
    if (_isPreliminary) return Colors.amber.shade800;
    if (_isHealthy) return const Color(0xFF2E7D32);
    return const Color(0xFFD32F2F);
  }

  String _statusText() {
    if (_isError) return 'ERROR';
    if (_isInvalid) return 'INVALID IMAGE';
    if (_isPreliminary) return 'PRELIMINARY DIAGNOSIS';
    if (_isHealthy) return 'HEALTHY';
    return 'CONFIRMED RESULT';
  }

  IconData _statusIcon() {
    if (_isError) return Icons.error_outline;
    if (_isInvalid) return Icons.warning_amber_rounded;
    if (_isPreliminary) return Icons.help_outline;
    if (_isHealthy) return Icons.check_circle_outline;
    return Icons.healing_outlined;
  }

  Color _confidenceColor() {
    if (_isError) return Colors.redAccent;
    if (_isInvalid) return Colors.orange;
    if (_isPreliminary) return Colors.amber.shade800;
    if (confidence < 85) return Colors.amber;
    return const Color(0xFF2E8B84);
  }

  String _confidenceLabel() {
    if (_isError) return 'Something went wrong';
    if (_isInvalid) return 'Retake a clear tomato leaf photo';
    if (_isPreliminary) return 'Moderate confidence';
    if (confidence >= 85) return 'High confidence';
    return 'Low confidence';
  }

  String _retakeTip() {
    return 'Retake close-up photo in good light.\n'
        'Keep leaf centered, avoid shadows, blur, and background objects.';
  }

  String _diseaseDescription(String label) {
    const descriptions = {
      'Bacterial Spot':
          'Caused by Xanthomonas bacteria. Appears as dark, water-soaked spots. Improve water management and consider copper-based sprays.',
      'Early Blight':
          'Fungal disease starting on lower leaves. Brown spots with concentric rings. Remove infected leaves and improve airflow.',
      'Late Blight':
          'Very destructive. Rapid spreading patches and rot. Treat immediately and remove severely infected plants.',
      'Leaf Mold':
          'Favours humid conditions. Yellow patches on top with mold underneath. Improve ventilation and reduce humidity.',
      'Septoria Leaf Spot':
          'Small circular spots with dark borders. Spreads via water splash. Practice sanitation and avoid overhead watering.',
      'Spider Mites':
          'Pest causing stippling/yellowing. Thrives in dry conditions. Use miticides and increase humidity around plants.',
      'Target Spot':
          'Concentric ring patterns. Remove affected leaves and apply recommended fungicide if severe.',
      'Tomato Mosaic Virus':
          'Mottling and leaf distortion. Spreads by contact. No cure—remove infected plants and disinfect tools.',
      'Tomato Yellow Leaf Curl Virus':
          'Yellowing + leaf curling. Spread by whiteflies. Control insects and remove infected plants.',
      'Healthy':
          'Leaf appears healthy. Maintain good watering, nutrition, airflow, and pest monitoring.',
      'Powdery Mildew':
          'White powdery coating. Improve airflow and apply sulfur-based fungicide if needed.',
    };

    return descriptions[label] ??
        'No detailed description available. Consider consulting an agricultural expert.';
  }

  List<MapEntry<String, double>> _topScores(int k) {
    final m = allScores;
    if (m == null || m.isEmpty) return [];

    final entries = <MapEntry<String, double>>[];
    for (final e in m.entries) {
      final v = e.value;
      if (v is num) entries.add(MapEntry(e.key.toString(), v.toDouble()));
    }

    entries.sort((a, b) => b.value.compareTo(a.value));
    return entries.take(k).toList();
  }

  @override
  Widget build(BuildContext context) {
    final top3 = _topScores(3);
    final statusColor = _statusColor();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F2),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 10, 16, 18),
              decoration: const BoxDecoration(
                color: Color(0xFF0E3B2E),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(26),
                  bottomRight: Radius.circular(26),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                          color: Colors.white,
                          size: 18,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: Colors.white24),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(_statusIcon(), size: 16, color: statusColor),
                            const SizedBox(width: 6),
                            Text(
                              _statusText(),
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.95),
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Icon(Icons.eco, color: Colors.white, size: 34),
                  const SizedBox(height: 8),
                  const Text(
                    'DETECTION RESULT',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _confidenceLabel().toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 11,
                      letterSpacing: 1.4,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
                child: Column(
                  children: [
                    // Image card
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Image.file(
                          File(imagePath),
                          height: 230,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Result card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            disease,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: statusColor,
                            ),
                          ),
                          const SizedBox(height: 10),

                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: _confidenceColor().withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Confidence: ${confidence.toStringAsFixed(2)}%',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: _confidenceColor(),
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Icon(
                                Icons.insights_outlined,
                                size: 18,
                                color: Colors.grey.shade500,
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: (confidence.clamp(0, 100)) / 100,
                              minHeight: 12,
                              backgroundColor: Colors.grey.shade200,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                _confidenceColor(),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            _confidenceLabel(),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: _confidenceColor(),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Tips card
                    if (_isInvalid || _isPreliminary)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.amber.shade50,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.amber.shade200),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.lightbulb_outline,
                              color: Colors.amber.shade800,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                _isInvalid
                                    ? 'This photo does not look like a tomato leaf or the prediction is uncertain.\n\n$_retakeTip'
                                    : 'This is a preliminary diagnosis.\n\n$_retakeTip',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  height: 1.45,
                                  color: Colors.amber.shade900,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                    const SizedBox(height: 14),

                    // Disease description (only if valid)
                    if (!_isError && !_isInvalid)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Description & Recommendations',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                                color: Colors.grey.shade800,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _diseaseDescription(disease),
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.55,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),

                    const SizedBox(height: 14),

                    // Top predictions
                    if (top3.isNotEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Top Predictions',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                                color: Colors.grey.shade800,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ...top3.map((e) {
                              final name = e.key;
                              final score = e.value;
                              final isWinner = name == disease;

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            name,
                                            style: TextStyle(
                                              fontSize: 12.5,
                                              fontWeight: isWinner
                                                  ? FontWeight.w900
                                                  : FontWeight.w600,
                                              color: isWinner
                                                  ? Colors.black
                                                  : Colors.grey.shade700,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          '${score.toStringAsFixed(1)}%',
                                          style: TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w900,
                                            color: isWinner
                                                ? const Color(0xFF2E8B84)
                                                : Colors.grey.shade600,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: LinearProgressIndicator(
                                        value: (score.clamp(0, 100)) / 100,
                                        minHeight: 8,
                                        backgroundColor: Colors.grey.shade200,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          isWinner
                                              ? const Color(0xFF2E8B84)
                                              : Colors.grey.shade400,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ],
                        ),
                      ),

                    const SizedBox(height: 90),
                  ],
                ),
              ),
            ),

            // Bottom button
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E8B84),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  icon: const Icon(Icons.camera_alt, color: Colors.white),
                  label: const Text(
                    'Scan Another Leaf',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}