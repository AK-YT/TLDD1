// import 'package:flutter/material.dart';
// import 'package:project/screens/upload/upload_leaf_screen.dart';

// class HistoryScreen extends StatefulWidget {
//   const HistoryScreen({super.key});

//   @override
//   State<HistoryScreen> createState() => _HistoryScreenState();
// }

// class _HistoryScreenState extends State<HistoryScreen> {
//   String _selectedFilter = 'ALL';

//   final List<String> filters = ['ALL', 'HEALTHY', 'FUNGAL', 'BACTERIAL'];

//   final List<Map<String, dynamic>> history = [
//     {
//       'title': 'Target Spot',
//       'type': 'FUNGAL DISEASE',
//       'confidence': 94,
//       'date': 'Oct 24, 2023',
//       'time': '11:32 AM',
//       'severity': 'MEDIUM',
//       'severityColor': Color(0xFFF57C00),
//       'icon': Icons.blur_circular,
//       'bgColor': Color(0xFFFFF3E0),
//       'typeColor': Color(0xFFF57C00),
//     },
//     {
//       'title': 'Early Blight',
//       'type': 'FUNGAL INFECTION',
//       'confidence': 87,
//       'date': 'Oct 22, 2023',
//       'time': '9:15 AM',
//       'severity': 'HIGH',
//       'severityColor': Color(0xFFD32F2F),
//       'icon': Icons.grain,
//       'bgColor': Color(0xFFFFEBEE),
//       'typeColor': Color(0xFFF57C00),
//     },
//     {
//       'title': 'Healthy Leaf',
//       'type': 'HEALTHY',
//       'confidence': 99,
//       'date': 'Oct 18, 2023',
//       'time': '3:44 PM',
//       'severity': 'NONE',
//       'severityColor': Color(0xFF2E7D32),
//       'icon': Icons.check_circle_outline,
//       'bgColor': Color(0xFFE8F5E9),
//       'typeColor': Color(0xFF2E7D32),
//     },
//     {
//       'title': 'Late Blight',
//       'type': 'FUNGAL DISEASE',
//       'confidence': 82,
//       'date': 'Oct 15, 2023',
//       'time': '2:10 PM',
//       'severity': 'HIGH',
//       'severityColor': Color(0xFFD32F2F),
//       'icon': Icons.coronavirus_outlined,
//       'bgColor': Color(0xFFFFEBEE),
//       'typeColor': Color(0xFFF57C00),
//     },
//     {
//       'title': 'Bacterial Spot',
//       'type': 'BACTERIAL INFECTION',
//       'confidence': 91,
//       'date': 'Oct 12, 2023',
//       'time': '8:05 AM',
//       'severity': 'HIGH',
//       'severityColor': Color(0xFFD32F2F),
//       'icon': Icons.coronavirus_outlined,
//       'bgColor': Color(0xFFFFEBEE),
//       'typeColor': Color(0xFFD32F2F),
//     },
//     {
//       'title': 'Leaf Mold',
//       'type': 'FUNGAL DISEASE',
//       'confidence': 78,
//       'date': 'Oct 9, 2023',
//       'time': '5:50 PM',
//       'severity': 'LOW',
//       'severityColor': Color(0xFF388E3C),
//       'icon': Icons.cloud_outlined,
//       'bgColor': Color(0xFFE8F5E9),
//       'typeColor': Color(0xFFF57C00),
//     },
//     {
//       'title': 'Healthy Leaf',
//       'type': 'HEALTHY',
//       'confidence': 97,
//       'date': 'Oct 5, 2023',
//       'time': '10:20 AM',
//       'severity': 'NONE',
//       'severityColor': Color(0xFF2E7D32),
//       'icon': Icons.check_circle_outline,
//       'bgColor': Color(0xFFE8F5E9),
//       'typeColor': Color(0xFF2E7D32),
//     },
//   ];

//   List<Map<String, dynamic>> get filteredHistory {
//     if (_selectedFilter == 'ALL') return history;
//     if (_selectedFilter == 'HEALTHY') {
//       return history.where((h) => h['type'] == 'HEALTHY').toList();
//     }
//     if (_selectedFilter == 'FUNGAL') {
//       return history
//           .where((h) => (h['type'] as String).contains('FUNGAL'))
//           .toList();
//     }
//     if (_selectedFilter == 'BACTERIAL') {
//       return history
//           .where((h) => (h['type'] as String).contains('BACTERIAL'))
//           .toList();
//     }
//     return history;
//   }

//   int get healthyCount => history.where((h) => h['type'] == 'HEALTHY').length;
//   int get diseasedCount => history.where((h) => h['type'] != 'HEALTHY').length;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF4F7F2),
//       floatingActionButton: FloatingActionButton.extended(
//         heroTag: null,
//         backgroundColor: const Color(0xFF2E8B84),
//         icon: const Icon(Icons.camera_alt, color: Colors.white),
//         label: const Text(
//           'SCAN LEAF',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.w700,
//             letterSpacing: 1,
//           ),
//         ),
//         onPressed: () => Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const UploadLeafScreen()),
//         ),
//       ),
//       body: Column(
//         children: [
//           /// 🔝 HEADER
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.fromLTRB(20, 48, 20, 24),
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
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: const [
//                     Icon(Icons.history, color: Colors.white, size: 26),
//                     SizedBox(width: 8),
//                     Text(
//                       'SCAN HISTORY',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.w800,
//                         letterSpacing: 2,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 6),
//                 const Text(
//                   'ALL YOUR PAST DETECTIONS',
//                   style: TextStyle(
//                     color: Colors.white54,
//                     fontSize: 11,
//                     letterSpacing: 2,
//                   ),
//                 ),
//                 const SizedBox(height: 20),

//                 /// 📊 Mini stats row
//                 Row(
//                   children: [
//                     Expanded(
//                       child: _HeaderStat(
//                         value: '${history.length}',
//                         label: 'Total Scans',
//                         icon: Icons.document_scanner_outlined,
//                       ),
//                     ),
//                     Container(width: 1, height: 36, color: Colors.white24),
//                     Expanded(
//                       child: _HeaderStat(
//                         value: '$healthyCount',
//                         label: 'Healthy',
//                         icon: Icons.check_circle_outline,
//                       ),
//                     ),
//                     Container(width: 1, height: 36, color: Colors.white24),
//                     Expanded(
//                       child: _HeaderStat(
//                         value: '$diseasedCount',
//                         label: 'Diseased',
//                         icon: Icons.warning_amber_outlined,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),

//           const SizedBox(height: 16),

//           /// 🔘 FILTER CHIPS
//           SizedBox(
//             height: 36,
//             child: ListView.separated(
//               scrollDirection: Axis.horizontal,
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               itemCount: filters.length,
//               separatorBuilder: (_, __) => const SizedBox(width: 8),
//               itemBuilder: (context, index) {
//                 final f = filters[index];
//                 final isSelected = _selectedFilter == f;
//                 return GestureDetector(
//                   onTap: () => setState(() => _selectedFilter = f),
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 200),
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 18,
//                       vertical: 8,
//                     ),
//                     decoration: BoxDecoration(
//                       color: isSelected
//                           ? const Color(0xFF0E3B2E)
//                           : Colors.white,
//                       borderRadius: BorderRadius.circular(20),
//                       border: Border.all(
//                         color: isSelected
//                             ? const Color(0xFF0E3B2E)
//                             : Colors.grey.shade300,
//                       ),
//                     ),
//                     child: Text(
//                       f,
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w700,
//                         letterSpacing: 0.5,
//                         color: isSelected ? Colors.white : Colors.black54,
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),

//           const SizedBox(height: 14),

//           /// 📋 RESULTS COUNT
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: Row(
//               children: [
//                 Text(
//                   '${filteredHistory.length} result${filteredHistory.length != 1 ? 's' : ''}',
//                   style: const TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.black54,
//                   ),
//                 ),
//                 const Spacer(),
//                 const Icon(Icons.sort, size: 16, color: Colors.grey),
//                 const SizedBox(width: 4),
//                 const Text(
//                   'Latest First',
//                   style: TextStyle(fontSize: 12, color: Colors.grey),
//                 ),
//               ],
//             ),
//           ),

//           const SizedBox(height: 10),

//           /// 📜 HISTORY LIST
//           Expanded(
//             child: filteredHistory.isEmpty
//                 ? const Center(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Icon(Icons.search_off, size: 48, color: Colors.grey),
//                         SizedBox(height: 12),
//                         Text(
//                           'No results found',
//                           style: TextStyle(color: Colors.grey, fontSize: 14),
//                         ),
//                       ],
//                     ),
//                   )
//                 : ListView.builder(
//                     padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
//                     itemCount: filteredHistory.length,
//                     itemBuilder: (context, index) {
//                       final h = filteredHistory[index];
//                       return Container(
//                         margin: const EdgeInsets.only(bottom: 12),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(16),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.04),
//                               blurRadius: 8,
//                               offset: const Offset(0, 2),
//                             ),
//                           ],
//                         ),
//                         child: Row(
//                           children: [
//                             /// Left color accent bar
//                             Container(
//                               width: 5,
//                               height: 80,
//                               decoration: BoxDecoration(
//                                 color: h['typeColor'],
//                                 borderRadius: const BorderRadius.only(
//                                   topLeft: Radius.circular(16),
//                                   bottomLeft: Radius.circular(16),
//                                 ),
//                               ),
//                             ),

//                             /// Icon
//                             Padding(
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 12,
//                               ),
//                               child: Container(
//                                 width: 48,
//                                 height: 48,
//                                 decoration: BoxDecoration(
//                                   color: h['bgColor'],
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 child: Icon(
//                                   h['icon'],
//                                   color: h['typeColor'],
//                                   size: 24,
//                                 ),
//                               ),
//                             ),

//                             /// Info
//                             Expanded(
//                               child: Padding(
//                                 padding: const EdgeInsets.symmetric(
//                                   vertical: 14,
//                                 ),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       h['title'],
//                                       style: const TextStyle(
//                                         fontWeight: FontWeight.w700,
//                                         fontSize: 14,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 3),
//                                     Text(
//                                       h['type'],
//                                       style: TextStyle(
//                                         fontSize: 10,
//                                         fontWeight: FontWeight.w700,
//                                         color: h['typeColor'],
//                                         letterSpacing: 0.5,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Row(
//                                       children: [
//                                         Icon(
//                                           Icons.schedule,
//                                           size: 11,
//                                           color: Colors.grey.shade400,
//                                         ),
//                                         const SizedBox(width: 3),
//                                         Text(
//                                           '${h['date']}  ·  ${h['time']}',
//                                           style: TextStyle(
//                                             fontSize: 11,
//                                             color: Colors.grey.shade400,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),

//                             /// Right: confidence + severity
//                             Padding(
//                               padding: const EdgeInsets.only(right: 14),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.end,
//                                 children: [
//                                   /// Confidence bar
//                                   Text(
//                                     '${h['confidence']}%',
//                                     style: const TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w800,
//                                       color: Color(0xFF0E3B2E),
//                                     ),
//                                   ),
//                                   const SizedBox(height: 2),
//                                   SizedBox(
//                                     width: 52,
//                                     child: ClipRRect(
//                                       borderRadius: BorderRadius.circular(4),
//                                       child: LinearProgressIndicator(
//                                         value: h['confidence'] / 100,
//                                         minHeight: 5,
//                                         backgroundColor: Colors.grey.shade200,
//                                         valueColor:
//                                             AlwaysStoppedAnimation<Color>(
//                                               h['typeColor'],
//                                             ),
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(height: 8),
//                                   if (h['severity'] != 'NONE')
//                                     Container(
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 7,
//                                         vertical: 3,
//                                       ),
//                                       decoration: BoxDecoration(
//                                         color: (h['severityColor'] as Color)
//                                             .withOpacity(0.1),
//                                         borderRadius: BorderRadius.circular(6),
//                                       ),
//                                       child: Text(
//                                         h['severity'],
//                                         style: TextStyle(
//                                           fontSize: 9,
//                                           fontWeight: FontWeight.w700,
//                                           color: h['severityColor'],
//                                           letterSpacing: 0.5,
//                                         ),
//                                       ),
//                                     )
//                                   else
//                                     Container(
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 7,
//                                         vertical: 3,
//                                       ),
//                                       decoration: BoxDecoration(
//                                         color: const Color(
//                                           0xFF2E7D32,
//                                         ).withOpacity(0.1),
//                                         borderRadius: BorderRadius.circular(6),
//                                       ),
//                                       child: const Text(
//                                         'HEALTHY',
//                                         style: TextStyle(
//                                           fontSize: 9,
//                                           fontWeight: FontWeight.w700,
//                                           color: Color(0xFF2E7D32),
//                                           letterSpacing: 0.5,
//                                         ),
//                                       ),
//                                     ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// 📊 Header stat widget
// class _HeaderStat extends StatelessWidget {
//   final String value;
//   final String label;
//   final IconData icon;

//   const _HeaderStat({
//     required this.value,
//     required this.label,
//     required this.icon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, color: Colors.white70, size: 14),
//             const SizedBox(width: 5),
//             Text(
//               value,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 18,
//                 fontWeight: FontWeight.w800,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 2),
//         Text(
//           label,
//           style: const TextStyle(color: Colors.white54, fontSize: 11),
//         ),
//       ],
//     );
//   }
// }


























import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:project/core/app_state.dart';
import 'package:project/screens/upload/upload_leaf_screen.dart';
import '../../services/scan_service.dart';
import '../login and reg/login.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String _selectedFilter = 'ALL';
  bool _loading = false;
  String? _error;

  final List<String> filters = ['ALL', 'HEALTHY', 'FUNGAL', 'BACTERIAL'];

  List<Map<String, dynamic>> _history = [];

  @override
  void initState() {
    super.initState();
    _loadHistoryIfLoggedIn();
    AppState.instance.isLoggedIn.addListener(_onLoginChange);
  }

  @override
  void dispose() {
    AppState.instance.isLoggedIn.removeListener(_onLoginChange);
    super.dispose();
  }

  void _onLoginChange() {
    if (AppState.instance.isLoggedIn.value) {
      _loadHistoryIfLoggedIn();
    } else {
      setState(() {
        _history = [];
        _error = null;
      });
    }
  }

  Future<void> _loadHistoryIfLoggedIn() async {
    if (!AppState.instance.isLoggedIn.value) return;

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final data = await ScanService.getMyHistory(limit: 300);

      // normalize to UI format (your existing keys)
      final normalized = data.map((s) => _mapScanToUi(s)).toList();

      setState(() => _history = normalized);
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Map<String, dynamic> _mapScanToUi(Map<String, dynamic> scan) {
    final disease = (scan['disease'] ?? 'Unknown').toString();
    // final category = (scan['category'] ?? 'OTHER').toString(); // HEALTHY/FUNGAL/BACTERIAL...
    final category = (scan['type'] ?? 'OTHER').toString();
    final confidence = (scan['confidence'] is num) ? (scan['confidence'] as num).toDouble() : 0.0;

    final createdAtStr = (scan['createdAt'] ?? '').toString();
    DateTime createdAt;
    try {
      createdAt = DateTime.parse(createdAtStr).toLocal();
    } catch (_) {
      createdAt = DateTime.now();
    }

    final date = DateFormat('MMM d, yyyy').format(createdAt);
    final time = DateFormat('h:mm a').format(createdAt);

    // UI mapping for colors/icons similar to your mock list
    final ui = _uiForCategoryAndDisease(category, disease, confidence);

    return {
      'title': disease,
      'type': ui['typeText'],
      'confidence': confidence.round(),
      'date': date,
      'time': time,
      'severity': ui['severity'],
      'severityColor': ui['severityColor'],
      'icon': ui['icon'],
      'bgColor': ui['bgColor'],
      'typeColor': ui['typeColor'],
    };
  }

  Map<String, dynamic> _uiForCategoryAndDisease(String category, String disease, double confidence) {
    // type text
    String typeText;
    Color typeColor;
    Color bgColor;
    IconData icon;

    if (category == 'HEALTHY' || disease.toLowerCase().contains('healthy')) {
      typeText = 'HEALTHY';
      typeColor = const Color(0xFF2E7D32);
      bgColor = const Color(0xFFE8F5E9);
      icon = Icons.check_circle_outline;
    } else if (category == 'BACTERIAL' || disease.toLowerCase().contains('bacterial')) {
      typeText = 'BACTERIAL INFECTION';
      typeColor = const Color(0xFFD32F2F);
      bgColor = const Color(0xFFFFEBEE);
      icon = Icons.coronavirus_outlined;
    } else if (category == 'FUNGAL') {
      typeText = 'FUNGAL DISEASE';
      typeColor = const Color(0xFFF57C00);
      bgColor = const Color(0xFFFFF3E0);

      // pick icon based on disease name
      final d = disease.toLowerCase();
      if (d.contains('mold')) icon = Icons.cloud_outlined;
      else if (d.contains('septoria')) icon = Icons.radio_button_unchecked;
      else if (d.contains('late')) icon = Icons.grain;
      else icon = Icons.blur_circular;
    } else {
      typeText = 'OTHER';
      typeColor = const Color(0xFF7B4FBF);
      bgColor = const Color(0xFFF3E5F5);
      icon = Icons.science_outlined;
    }

    // severity mapping
    String severity;
    Color severityColor;
    if (typeText == 'HEALTHY') {
      severity = 'NONE';
      severityColor = const Color(0xFF2E7D32);
    } else if (confidence >= 90) {
      severity = 'HIGH';
      severityColor = const Color(0xFFD32F2F);
    } else if (confidence >= 75) {
      severity = 'MEDIUM';
      severityColor = const Color(0xFFF57C00);
    } else {
      severity = 'LOW';
      severityColor = const Color(0xFF388E3C);
    }

    return {
      'typeText': typeText,
      'typeColor': typeColor,
      'bgColor': bgColor,
      'icon': icon,
      'severity': severity,
      'severityColor': severityColor,
    };
  }

  List<Map<String, dynamic>> get filteredHistory {
    if (_selectedFilter == 'ALL') return _history;

    if (_selectedFilter == 'HEALTHY') {
      return _history.where((h) => (h['type'] as String) == 'HEALTHY').toList();
    }

    if (_selectedFilter == 'FUNGAL') {
      return _history.where((h) => (h['type'] as String).contains('FUNGAL')).toList();
    }

    if (_selectedFilter == 'BACTERIAL') {
      return _history.where((h) => (h['type'] as String).contains('BACTERIAL')).toList();
    }

    return _history;
  }

  int get healthyCount => _history.where((h) => (h['type'] as String) == 'HEALTHY').length;
  int get diseasedCount => _history.where((h) => (h['type'] as String) != 'HEALTHY').length;

  void _goLogin() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final loggedIn = AppState.instance.isLoggedIn.value;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F2),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        backgroundColor: const Color(0xFF2E8B84),
        icon: const Icon(Icons.camera_alt, color: Colors.white),
        label: const Text(
          'SCAN LEAF',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
          ),
        ),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const UploadLeafScreen()),
        ),
      ),
      body: Column(
        children: [
          /// 🔝 HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 48, 20, 24),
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
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.history, color: Colors.white, size: 26),
                    SizedBox(width: 8),
                    Text(
                      'SCAN HISTORY',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'ALL YOUR PAST DETECTIONS',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 11,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 20),

                /// 📊 Mini stats row
                Row(
                  children: [
                    Expanded(
                      child: _HeaderStat(
                        value: '${_history.length}',
                        label: 'Total Scans',
                        icon: Icons.document_scanner_outlined,
                      ),
                    ),
                    Container(width: 1, height: 36, color: Colors.white24),
                    Expanded(
                      child: _HeaderStat(
                        value: '$healthyCount',
                        label: 'Healthy',
                        icon: Icons.check_circle_outline,
                      ),
                    ),
                    Container(width: 1, height: 36, color: Colors.white24),
                    Expanded(
                      child: _HeaderStat(
                        value: '$diseasedCount',
                        label: 'Diseased',
                        icon: Icons.warning_amber_outlined,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // login hint
                if (!loggedIn)
                  GestureDetector(
                    onTap: _goLogin,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.lock_outline, color: Colors.white70, size: 16),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Login required to view your history',
                              style: TextStyle(color: Colors.white70, fontSize: 12),
                            ),
                          ),
                          Text(
                            'Login →',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          /// 🔘 FILTER CHIPS
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final f = filters[index];
                final isSelected = _selectedFilter == f;
                return GestureDetector(
                  onTap: () => setState(() => _selectedFilter = f),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF0E3B2E) : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? const Color(0xFF0E3B2E) : Colors.grey.shade300,
                      ),
                    ),
                    child: Text(
                      f,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                        color: isSelected ? Colors.white : Colors.black54,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 14),

          /// 📋 STATUS ROW
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  _loading
                      ? 'Loading...'
                      : '${filteredHistory.length} result${filteredHistory.length != 1 ? 's' : ''}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black54,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: loggedIn ? _loadHistoryIfLoggedIn : null,
                  icon: const Icon(Icons.refresh, size: 18, color: Colors.grey),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          /// 📜 HISTORY LIST
          Expanded(
            child: !loggedIn
                ? const Center(
                    child: Text('Login to view scan history', style: TextStyle(color: Colors.grey)),
                  )
                : _loading
                    ? const Center(child: CircularProgressIndicator(color: Color(0xFF2E8B84)))
                    : (_error != null)
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.error_outline, size: 44, color: Colors.redAccent),
                                  const SizedBox(height: 10),
                                  Text(_error!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54)),
                                  const SizedBox(height: 12),
                                  ElevatedButton(
                                    onPressed: _loadHistoryIfLoggedIn,
                                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2E8B84)),
                                    child: const Text('Retry'),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : filteredHistory.isEmpty
                            ? const Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.search_off, size: 48, color: Colors.grey),
                                    SizedBox(height: 12),
                                    Text('No results found', style: TextStyle(color: Colors.grey, fontSize: 14)),
                                  ],
                                ),
                              )
                            : ListView.builder(
                                padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                                itemCount: filteredHistory.length,
                                itemBuilder: (context, index) {
                                  final h = filteredHistory[index];
                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.04),
                                          blurRadius: 8,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        /// Left color accent bar
                                        Container(
                                          width: 5,
                                          height: 80,
                                          decoration: BoxDecoration(
                                            color: h['typeColor'],
                                            borderRadius: const BorderRadius.only(
                                              topLeft: Radius.circular(16),
                                              bottomLeft: Radius.circular(16),
                                            ),
                                          ),
                                        ),

                                        /// Icon
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 12),
                                          child: Container(
                                            width: 48,
                                            height: 48,
                                            decoration: BoxDecoration(
                                              color: h['bgColor'],
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Icon(
                                              h['icon'],
                                              color: h['typeColor'],
                                              size: 24,
                                            ),
                                          ),
                                        ),

                                        /// Info
                                        Expanded(
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(vertical: 14),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  h['title'],
                                                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                                                ),
                                                const SizedBox(height: 3),
                                                Text(
                                                  h['type'],
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w700,
                                                    color: h['typeColor'],
                                                    letterSpacing: 0.5,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Row(
                                                  children: [
                                                    Icon(Icons.schedule, size: 11, color: Colors.grey.shade400),
                                                    const SizedBox(width: 3),
                                                    Text(
                                                      '${h['date']}  ·  ${h['time']}',
                                                      style: TextStyle(fontSize: 11, color: Colors.grey.shade400),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),

                                        /// Right: confidence + severity
                                        Padding(
                                          padding: const EdgeInsets.only(right: 14),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                '${h['confidence']}%',
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w800,
                                                  color: Color(0xFF0E3B2E),
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              SizedBox(
                                                width: 52,
                                                child: ClipRRect(
                                                  borderRadius: BorderRadius.circular(4),
                                                  child: LinearProgressIndicator(
                                                    value: (h['confidence'] as int) / 100,
                                                    minHeight: 5,
                                                    backgroundColor: Colors.grey.shade200,
                                                    valueColor: AlwaysStoppedAnimation<Color>(h['typeColor']),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              if (h['severity'] != 'NONE')
                                                Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                                  decoration: BoxDecoration(
                                                    color: (h['severityColor'] as Color).withOpacity(0.1),
                                                    borderRadius: BorderRadius.circular(6),
                                                  ),
                                                  child: Text(
                                                    h['severity'],
                                                    style: TextStyle(
                                                      fontSize: 9,
                                                      fontWeight: FontWeight.w700,
                                                      color: h['severityColor'],
                                                      letterSpacing: 0.5,
                                                    ),
                                                  ),
                                                )
                                              else
                                                Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                                  decoration: BoxDecoration(
                                                    color: const Color(0xFF2E7D32).withOpacity(0.1),
                                                    borderRadius: BorderRadius.circular(6),
                                                  ),
                                                  child: const Text(
                                                    'HEALTHY',
                                                    style: TextStyle(
                                                      fontSize: 9,
                                                      fontWeight: FontWeight.w700,
                                                      color: Color(0xFF2E7D32),
                                                      letterSpacing: 0.5,
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
          ),
        ],
      ),
    );
  }
}

/// 📊 Header stat widget
class _HeaderStat extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const _HeaderStat({
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white70, size: 14),
            const SizedBox(width: 5),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(color: Colors.white54, fontSize: 11),
        ),
      ],
    );
  }
}
