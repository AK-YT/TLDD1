// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:project/screens/upload/upload_leaf_screen.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   final PageController _pageController = PageController(viewportFraction: 0.82);
//   int _currentIndex = 0;
//   Timer? _timer;

//   final List<Map<String, dynamic>> diseases = [
//     {
//       'title': 'Bacterial Spot',
//       'type': 'BACTERIAL INFECTION',
//       'description': 'Dark, water-soaked lesions on leaves and fruit.',
//       'severity': 'HIGH',
//       'color': Color(0xFFD32F2F),
//       'icon': Icons.coronavirus_outlined,
//       'bgColor': Color(0xFFFFEBEE),
//     },
//     {
//       'title': 'Early Blight',
//       'type': 'FUNGAL DISEASE',
//       'description':
//           'Concentric dark rings forming a target pattern on leaves.',
//       'severity': 'MEDIUM',
//       'color': Color(0xFFF57C00),
//       'icon': Icons.blur_circular,
//       'bgColor': Color(0xFFFFF3E0),
//     },
//     {
//       'title': 'Late Blight',
//       'type': 'FUNGAL DISEASE',
//       'description': 'Greasy grey-green patches that spread rapidly.',
//       'severity': 'HIGH',
//       'color': Color(0xFFF57C00),
//       'icon': Icons.grain,
//       'bgColor': Color(0xFFFFF8E1),
//     },
//     {
//       'title': 'Leaf Mold',
//       'type': 'FUNGAL DISEASE',
//       'description': 'Pale green/yellow spots on upper leaf surface.',
//       'severity': 'LOW',
//       'color': Color(0xFF388E3C),
//       'icon': Icons.cloud_outlined,
//       'bgColor': Color(0xFFE8F5E9),
//     },
//     {
//       'title': 'Septoria Leaf Spot',
//       'type': 'FUNGAL DISEASE',
//       'description':
//           'Small circular spots with dark borders and light centers.',
//       'severity': 'MEDIUM',
//       'color': Color(0xFFF57C00),
//       'icon': Icons.radio_button_unchecked,
//       'bgColor': Color(0xFFFFF3E0),
//     },
//   ];

//   final List<Map<String, dynamic>> recentScans = [
//     {
//       'result': 'Early Blight',
//       'confidence': '94%',
//       'date': 'Today, 9:41 AM',
//       'status': 'DISEASED',
//       'statusColor': Color(0xFFF57C00),
//     },
//     {
//       'result': 'Healthy Leaf',
//       'confidence': '98%',
//       'date': 'Yesterday, 3:15 PM',
//       'status': 'HEALTHY',
//       'statusColor': Color(0xFF2E8B57),
//     },
//     {
//       'result': 'Bacterial Spot',
//       'confidence': '87%',
//       'date': 'Feb 16, 11:02 AM',
//       'status': 'DISEASED',
//       'statusColor': Color(0xFFD32F2F),
//     },
//   ];

//   final List<Map<String, dynamic>> tips = [
//     {
//       'icon': Icons.water_drop_outlined,
//       'title': 'Watering Tip',
//       'tag': 'SEASONAL',
//       'text':
//           'Avoid overhead watering in late afternoon. Water at the base in the morning to prevent early blight and bacterial spots.',
//     },
//     {
//       'icon': Icons.wb_sunny_outlined,
//       'title': 'Sunlight Guide',
//       'tag': 'GENERAL',
//       'text':
//           'Tomatoes need 6–8 hours of direct sunlight daily. Inadequate light weakens plants and increases disease susceptibility.',
//     },
//     {
//       'icon': Icons.cut_outlined,
//       'title': 'Pruning Advice',
//       'tag': 'CARE',
//       'text':
//           'Remove suckers and lower leaves regularly to improve airflow. Good circulation drastically reduces fungal infections.',
//     },
//   ];

//   int _tipIndex = 0;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _timer = Timer.periodic(const Duration(seconds: 4), (_) {
//         if (!mounted || !_pageController.hasClients) return;
//         _currentIndex = (_currentIndex + 1) % diseases.length;
//         _pageController.animateToPage(
//           _currentIndex,
//           duration: const Duration(milliseconds: 500),
//           curve: Curves.easeInOut,
//         );
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     _pageController.dispose();
//     super.dispose();
//   }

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
//       floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// 🔝 HEADER
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.fromLTRB(20, 48, 20, 28),
//               decoration: const BoxDecoration(
//                 color: Color(0xFF0E3B2E),
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(28),
//                   bottomRight: Radius.circular(28),
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const SizedBox(width: 8),
//                       Flexible(
//                         child: Text(
//                           'TOMATO LEAF DISEASE DETECTION',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 20,
//                             fontWeight: FontWeight.w800,
//                             letterSpacing: 2,
//                           ),
//                           maxLines: 2,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 6),
//                   const Text(
//                     'HAPPY LEAVES · HAPPY TOMATOES',
//                     style: TextStyle(
//                       color: Colors.white54,
//                       fontSize: 11,
//                       letterSpacing: 2,
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   /// 🔍 SEARCH BAR
//                   Container(
//                     height: 44,
//                     padding: const EdgeInsets.symmetric(horizontal: 14),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.12),
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(
//                         color: Colors.white.withOpacity(0.2),
//                         width: 1,
//                       ),
//                     ),
//                     child: const Row(
//                       children: [
//                         Icon(Icons.search, size: 18, color: Colors.white54),
//                         SizedBox(width: 10),
//                         Text(
//                           'Search diseases, symptoms...',
//                           style: TextStyle(color: Colors.white38, fontSize: 13),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 22),

//             /// ⚡ QUICK ACTIONS
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Row(
//                 children: [
//                   _QuickAction(
//                     icon: Icons.camera_alt_outlined,
//                     label: 'Scan\nLeaf',
//                     color: const Color(0xFF2E8B84),
//                     onTap: () => Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => const UploadLeafScreen(),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   _QuickAction(
//                     icon: Icons.history,
//                     label: 'My\nHistory',
//                     color: const Color(0xFF0E3B2E),
//                     onTap: () {},
//                   ),
//                   const SizedBox(width: 12),
//                   _QuickAction(
//                     icon: Icons.menu_book_outlined,
//                     label: 'Disease\nGuide',
//                     color: const Color(0xFFF57C00),
//                     onTap: () {},
//                   ),
//                   const SizedBox(width: 12),
//                   _QuickAction(
//                     icon: Icons.bar_chart_outlined,
//                     label: 'My\nReports',
//                     color: const Color(0xFF7B4FBF),
//                     onTap: () {},
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 26),

//             /// 📊 STATS BANNER
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 20,
//                   vertical: 16,
//                 ),
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [Color(0xFF1B5E20), Color(0xFF2E8B84)],
//                     begin: Alignment.centerLeft,
//                     end: Alignment.centerRight,
//                   ),
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     _StatItem(value: '42', label: 'Total\nScans'),
//                     _Divider(),
//                     _StatItem(value: '11', label: 'Diseases\nDetected'),
//                     _Divider(),
//                     _StatItem(value: '94%', label: 'Avg\nAccuracy'),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 26),

//             /// 📚 DISEASE ENCYCLOPEDIA CAROUSEL
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'Disease Encyclopedia',
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 10,
//                       vertical: 4,
//                     ),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF2E8B84).withOpacity(0.12),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: const Text(
//                       '11 SPECIES',
//                       style: TextStyle(
//                         fontSize: 10,
//                         color: Color(0xFF2E8B84),
//                         fontWeight: FontWeight.w700,
//                         letterSpacing: 0.5,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 14),

//             SizedBox(
//               height: 220,
//               child: PageView.builder(
//                 controller: _pageController,
//                 itemCount: diseases.length,
//                 onPageChanged: (i) => setState(() => _currentIndex = i),
//                 itemBuilder: (context, index) {
//                   final d = diseases[index];
//                   return Padding(
//                     padding: const EdgeInsets.only(left: 16, right: 10),
//                     child: Container(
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
//                       child: Row(
//                         children: [
//                           /// Left color accent
//                           Container(
//                             width: 6,
//                             decoration: BoxDecoration(
//                               color: d['color'],
//                               borderRadius: const BorderRadius.only(
//                                 topLeft: Radius.circular(18),
//                                 bottomLeft: Radius.circular(18),
//                               ),
//                             ),
//                           ),
//                           Expanded(
//                             child: Padding(
//                               padding: const EdgeInsets.all(16),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Row(
//                                     children: [
//                                       Container(
//                                         padding: const EdgeInsets.all(8),
//                                         decoration: BoxDecoration(
//                                           color: d['bgColor'],
//                                           borderRadius: BorderRadius.circular(
//                                             10,
//                                           ),
//                                         ),
//                                         child: Icon(
//                                           d['icon'],
//                                           color: d['color'],
//                                           size: 22,
//                                         ),
//                                       ),
//                                       const Spacer(),
//                                       Container(
//                                         padding: const EdgeInsets.symmetric(
//                                           horizontal: 8,
//                                           vertical: 4,
//                                         ),
//                                         decoration: BoxDecoration(
//                                           color:
//                                               (d['severity'] == 'HIGH'
//                                                       ? const Color(0xFFD32F2F)
//                                                       : d['severity'] ==
//                                                             'MEDIUM'
//                                                       ? const Color(0xFFF57C00)
//                                                       : const Color(0xFF388E3C))
//                                                   .withOpacity(0.12),
//                                           borderRadius: BorderRadius.circular(
//                                             8,
//                                           ),
//                                         ),
//                                         child: Text(
//                                           d['severity'],
//                                           style: TextStyle(
//                                             fontSize: 10,
//                                             fontWeight: FontWeight.w700,
//                                             color: d['severity'] == 'HIGH'
//                                                 ? const Color(0xFFD32F2F)
//                                                 : d['severity'] == 'MEDIUM'
//                                                 ? const Color(0xFFF57C00)
//                                                 : const Color(0xFF388E3C),
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   const SizedBox(height: 14),
//                                   Text(
//                                     d['title'],
//                                     style: const TextStyle(
//                                       fontSize: 17,
//                                       fontWeight: FontWeight.w700,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     d['type'],
//                                     style: TextStyle(
//                                       fontSize: 10,
//                                       fontWeight: FontWeight.w700,
//                                       color: d['color'],
//                                       letterSpacing: 0.5,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 10),
//                                   Text(
//                                     d['description'],
//                                     style: const TextStyle(
//                                       fontSize: 12,
//                                       color: Colors.black54,
//                                       height: 1.4,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 14),
//                                   Row(
//                                     children: [
//                                       const Text(
//                                         'Learn More',
//                                         style: TextStyle(
//                                           fontSize: 12,
//                                           fontWeight: FontWeight.w600,
//                                           color: Color(0xFF2E8B84),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 4),
//                                       const Icon(
//                                         Icons.arrow_forward,
//                                         size: 14,
//                                         color: Color(0xFF2E8B84),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),

//             /// Carousel dots
//             const SizedBox(height: 12),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: List.generate(
//                 diseases.length,
//                 (i) => AnimatedContainer(
//                   duration: const Duration(milliseconds: 300),
//                   margin: const EdgeInsets.symmetric(horizontal: 3),
//                   width: _currentIndex == i ? 20 : 6,
//                   height: 6,
//                   decoration: BoxDecoration(
//                     color: _currentIndex == i
//                         ? const Color(0xFF2E8B84)
//                         : Colors.grey.shade300,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 26),

//             /// 🕐 RECENT SCANS
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'Recent Scans',
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
//                   ),
//                   TextButton(
//                     onPressed: () {},
//                     style: TextButton.styleFrom(
//                       padding: EdgeInsets.zero,
//                       minimumSize: Size.zero,
//                       tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                     ),
//                     child: const Text(
//                       'See All',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Color(0xFF2E8B84),
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 12),

//             ...recentScans.map(
//               (scan) => Padding(
//                 padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
//                 child: Container(
//                   padding: const EdgeInsets.all(14),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(14),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.04),
//                         blurRadius: 6,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: Row(
//                     children: [
//                       Container(
//                         width: 46,
//                         height: 46,
//                         decoration: BoxDecoration(
//                           color: (scan['statusColor'] as Color).withOpacity(
//                             0.1,
//                           ),
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Icon(
//                           scan['status'] == 'HEALTHY'
//                               ? Icons.check_circle_outline
//                               : Icons.warning_amber_outlined,
//                           color: scan['statusColor'],
//                           size: 24,
//                         ),
//                       ),
//                       const SizedBox(width: 14),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               scan['result'],
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: 14,
//                               ),
//                             ),
//                             const SizedBox(height: 2),
//                             Text(
//                               scan['date'],
//                               style: const TextStyle(
//                                 fontSize: 11,
//                                 color: Colors.grey,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 8,
//                               vertical: 3,
//                             ),
//                             decoration: BoxDecoration(
//                               color: (scan['statusColor'] as Color).withOpacity(
//                                 0.1,
//                               ),
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: Text(
//                               scan['status'],
//                               style: TextStyle(
//                                 fontSize: 9,
//                                 fontWeight: FontWeight.w700,
//                                 color: scan['statusColor'],
//                                 letterSpacing: 0.5,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             scan['confidence'],
//                             style: const TextStyle(
//                               fontSize: 12,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.black54,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 26),

//             /// 💡 PRO TIPS (tappable, cycling)
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: const Text(
//                 'Pro Tips',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
//               ),
//             ),
//             const SizedBox(height: 12),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: GestureDetector(
//                 onTap: () =>
//                     setState(() => _tipIndex = (_tipIndex + 1) % tips.length),
//                 child: Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(14),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.04),
//                         blurRadius: 6,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.all(6),
//                             decoration: BoxDecoration(
//                               color: const Color(0xFF2E8B84).withOpacity(0.1),
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: Icon(
//                               tips[_tipIndex]['icon'],
//                               color: const Color(0xFF2E8B84),
//                               size: 16,
//                             ),
//                           ),
//                           const SizedBox(width: 8),
//                           Text(
//                             tips[_tipIndex]['title'],
//                             style: const TextStyle(
//                               fontWeight: FontWeight.w700,
//                               fontSize: 13,
//                             ),
//                           ),
//                           const Spacer(),
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 8,
//                               vertical: 3,
//                             ),
//                             decoration: BoxDecoration(
//                               color: const Color(0xFF2E8B84).withOpacity(0.1),
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: Text(
//                               tips[_tipIndex]['tag'],
//                               style: const TextStyle(
//                                 fontSize: 9,
//                                 color: Color(0xFF2E8B84),
//                                 fontWeight: FontWeight.w700,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//                       Text(
//                         tips[_tipIndex]['text'],
//                         style: const TextStyle(
//                           fontSize: 13,
//                           height: 1.5,
//                           color: Colors.black54,
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           Text(
//                             'Tap for next tip  ${_tipIndex + 1}/${tips.length}',
//                             style: const TextStyle(
//                               fontSize: 11,
//                               color: Colors.grey,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 120),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// ⚡ QUICK ACTION BUTTON
// class _QuickAction extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final Color color;
//   final VoidCallback onTap;

//   const _QuickAction({
//     required this.icon,
//     required this.label,
//     required this.color,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: GestureDetector(
//         onTap: onTap,
//         child: Container(
//           padding: const EdgeInsets.symmetric(vertical: 14),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(14),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.05),
//                 blurRadius: 6,
//                 offset: const Offset(0, 2),
//               ),
//             ],
//           ),
//           child: Column(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(8),
//                 decoration: BoxDecoration(
//                   color: color.withOpacity(0.12),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(icon, color: color, size: 20),
//               ),
//               const SizedBox(height: 6),
//               Text(
//                 label,
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(
//                   fontSize: 10,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                   height: 1.3,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// /// 📊 STAT ITEM
// class _StatItem extends StatelessWidget {
//   final String value;
//   final String label;

//   const _StatItem({required this.value, required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           value,
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 22,
//             fontWeight: FontWeight.w800,
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           textAlign: TextAlign.center,
//           style: const TextStyle(
//             color: Colors.white60,
//             fontSize: 11,
//             height: 1.3,
//           ),
//         ),
//       ],
//     );
//   }
// }

// /// Vertical divider for stats
// class _Divider extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 1,
//       height: 40,
//       color: Colors.white.withOpacity(0.2),
//     );
//   }
// }












import 'dart:async';
import 'package:flutter/material.dart';
import 'package:project/screens/upload/upload_leaf_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,

    /// ✅ If you already have a bottom-nav / root controller,
    /// pass callbacks that open the SAME "History" and "Chat" screens.
    this.onOpenHistory,
    this.onOpenChat,

    /// ✅ If you use named routes instead, set these route names.
    /// Defaults: '/history' and '/chat'
    this.historyRouteName = '/history',
    this.chatRouteName = '/chat',
  });

  final VoidCallback? onOpenHistory;
  final VoidCallback? onOpenChat;

  final String historyRouteName;
  final String chatRouteName;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.82);
  int _currentIndex = 0;
  Timer? _timer;

  final List<Map<String, dynamic>> diseases = [
    {
      'title': 'Bacterial Spot',
      'type': 'BACTERIAL INFECTION',
      'description': 'Dark, water-soaked lesions on leaves and fruit.',
      'severity': 'HIGH',
      'color': Color(0xFFD32F2F),
      'icon': Icons.coronavirus_outlined,
      'bgColor': Color(0xFFFFEBEE),
    },
    {
      'title': 'Early Blight',
      'type': 'FUNGAL DISEASE',
      'description': 'Concentric dark rings forming a target pattern on leaves.',
      'severity': 'MEDIUM',
      'color': Color(0xFFF57C00),
      'icon': Icons.blur_circular,
      'bgColor': Color(0xFFFFF3E0),
    },
    {
      'title': 'Late Blight',
      'type': 'FUNGAL DISEASE',
      'description': 'Greasy grey-green patches that spread rapidly.',
      'severity': 'HIGH',
      'color': Color(0xFFF57C00),
      'icon': Icons.grain,
      'bgColor': Color(0xFFFFF8E1),
    },
    {
      'title': 'Leaf Mold',
      'type': 'FUNGAL DISEASE',
      'description': 'Pale green/yellow spots on upper leaf surface.',
      'severity': 'LOW',
      'color': Color(0xFF388E3C),
      'icon': Icons.cloud_outlined,
      'bgColor': Color(0xFFE8F5E9),
    },
    {
      'title': 'Septoria Leaf Spot',
      'type': 'FUNGAL DISEASE',
      'description': 'Small circular spots with dark borders and light centers.',
      'severity': 'MEDIUM',
      'color': Color(0xFFF57C00),
      'icon': Icons.radio_button_unchecked,
      'bgColor': Color(0xFFFFF3E0),
    },
  ];

  final List<Map<String, dynamic>> recentScans = [
    {
      'result': 'Early Blight',
      'confidence': '94%',
      'date': 'Today, 9:41 AM',
      'status': 'DISEASED',
      'statusColor': Color(0xFFF57C00),
    },
    {
      'result': 'Healthy Leaf',
      'confidence': '98%',
      'date': 'Yesterday, 3:15 PM',
      'status': 'HEALTHY',
      'statusColor': Color(0xFF2E8B57),
    },
    {
      'result': 'Bacterial Spot',
      'confidence': '87%',
      'date': 'Feb 16, 11:02 AM',
      'status': 'DISEASED',
      'statusColor': Color(0xFFD32F2F),
    },
  ];

  final List<Map<String, dynamic>> tips = [
    {
      'icon': Icons.water_drop_outlined,
      'title': 'Watering Tip',
      'tag': 'SEASONAL',
      'text':
          'Avoid overhead watering in late afternoon. Water at the base in the morning to prevent early blight and bacterial spots.',
    },
    {
      'icon': Icons.wb_sunny_outlined,
      'title': 'Sunlight Guide',
      'tag': 'GENERAL',
      'text':
          'Tomatoes need 6–8 hours of direct sunlight daily. Inadequate light weakens plants and increases disease susceptibility.',
    },
    {
      'icon': Icons.cut_outlined,
      'title': 'Pruning Advice',
      'tag': 'CARE',
      'text':
          'Remove suckers and lower leaves regularly to improve airflow. Good circulation drastically reduces fungal infections.',
    },
  ];

  int _tipIndex = 0;

  // ✅ These two methods are the ONLY wiring you need.
  // They first try the callback (if your bottom nav controls navigation),
  // otherwise they try pushNamed using the route names, and if not found,
  // they show a helpful SnackBar.
  void _openHistory() {
    if (widget.onOpenHistory != null) {
      widget.onOpenHistory!.call();
      return;
    }
    _tryPushNamed(widget.historyRouteName, fallbackMessage: 'History');
  }

  void _openChat() {
    if (widget.onOpenChat != null) {
      widget.onOpenChat!.call();
      return;
    }
    _tryPushNamed(widget.chatRouteName, fallbackMessage: 'Chat');
  }

  void _tryPushNamed(String routeName, {required String fallbackMessage}) {
    try {
      Navigator.of(context).pushNamed(routeName);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '$fallbackMessage is not wired yet. '
            'Either pass onOpen$fallbackMessage callback to HomeScreen '
            'or define a named route "$routeName" in MaterialApp.',
          ),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _timer = Timer.periodic(const Duration(seconds: 4), (_) {
        if (!mounted || !_pageController.hasClients) return;
        _currentIndex = (_currentIndex + 1) % diseases.length;
        _pageController.animateToPage(
          _currentIndex,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔝 HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 48, 20, 28),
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
                    children: [
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'TOMATO LEAF DISEASE DETECTION',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 2,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'HAPPY LEAVES · HAPPY TOMATOES',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 11,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 20),

                  /// 🔍 SEARCH BAR (✅ now opens Chat)
                  GestureDetector(
                    onTap: _openChat,
                    child: Container(
                      height: 44,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, size: 18, color: Colors.white54),
                          SizedBox(width: 10),
                          Text(
                            'Search diseases, symptoms...',
                            style: TextStyle(color: Colors.white38, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            /// ⚡ QUICK ACTIONS (✅ wired as requested)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _QuickAction(
                    icon: Icons.camera_alt_outlined,
                    label: 'Scan\nLeaf',
                    color: const Color(0xFF2E8B84),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const UploadLeafScreen(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  _QuickAction(
                    icon: Icons.history,
                    label: 'My\nHistory',
                    color: const Color(0xFF0E3B2E),
                    onTap: _openHistory, // ✅ same as History
                  ),
                  const SizedBox(width: 12),
                  _QuickAction(
                    icon: Icons.menu_book_outlined,
                    label: 'Disease\nGuide',
                    color: const Color(0xFFF57C00),
                    onTap: _openChat, // ✅ same as Chat
                  ),
                  const SizedBox(width: 12),
                  _QuickAction(
                    icon: Icons.bar_chart_outlined,
                    label: 'My\nReports',
                    color: const Color(0xFF7B4FBF),
                    onTap: _openHistory, // ✅ same as History
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),

            /// 📊 STATS BANNER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1B5E20), Color(0xFF2E8B84)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _StatItem(value: '42', label: 'Total\nScans'),
                    _Divider(),
                    _StatItem(value: '11', label: 'Diseases\nDetected'),
                    _Divider(),
                    _StatItem(value: '94%', label: 'Avg\nAccuracy'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 26),

            /// 📚 DISEASE ENCYCLOPEDIA CAROUSEL
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Disease Encyclopedia',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E8B84).withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      '11 SPECIES',
                      style: TextStyle(
                        fontSize: 10,
                        color: Color(0xFF2E8B84),
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            SizedBox(
              height: 220,
              child: PageView.builder(
                controller: _pageController,
                itemCount: diseases.length,
                onPageChanged: (i) => setState(() => _currentIndex = i),
                itemBuilder: (context, index) {
                  final d = diseases[index];
                  return Padding(
                    padding: const EdgeInsets.only(left: 16, right: 10),
                    child: Container(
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
                      child: Row(
                        children: [
                          /// Left color accent
                          Container(
                            width: 6,
                            decoration: BoxDecoration(
                              color: d['color'],
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(18),
                                bottomLeft: Radius.circular(18),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: d['bgColor'],
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Icon(
                                          d['icon'],
                                          color: d['color'],
                                          size: 22,
                                        ),
                                      ),
                                      const Spacer(),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: ((d['severity'] == 'HIGH'
                                                      ? const Color(0xFFD32F2F)
                                                      : d['severity'] == 'MEDIUM'
                                                          ? const Color(0xFFF57C00)
                                                          : const Color(0xFF388E3C))
                                                  as Color)
                                              .withOpacity(0.12),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          d['severity'],
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w700,
                                            color: d['severity'] == 'HIGH'
                                                ? const Color(0xFFD32F2F)
                                                : d['severity'] == 'MEDIUM'
                                                    ? const Color(0xFFF57C00)
                                                    : const Color(0xFF388E3C),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
                                  Text(
                                    d['title'],
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    d['type'],
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: d['color'],
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    d['description'],
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.black54,
                                      height: 1.4,
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Row(
                                    children: const [
                                      Text(
                                        'Learn More',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF2E8B84),
                                        ),
                                      ),
                                      SizedBox(width: 4),
                                      Icon(
                                        Icons.arrow_forward,
                                        size: 14,
                                        color: Color(0xFF2E8B84),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            /// Carousel dots
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                diseases.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: _currentIndex == i ? 20 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: _currentIndex == i
                        ? const Color(0xFF2E8B84)
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 26),

            /// 🕐 RECENT SCANS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Recent Scans',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  TextButton(
                    onPressed: _openHistory, // ✅ optional: go to History on "See All"
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'See All',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF2E8B84),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            ...recentScans.map(
              (scan) => Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: (scan['statusColor'] as Color).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          scan['status'] == 'HEALTHY'
                              ? Icons.check_circle_outline
                              : Icons.warning_amber_outlined,
                          color: scan['statusColor'],
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              scan['result'],
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              scan['date'],
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: (scan['statusColor'] as Color).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              scan['status'],
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: scan['statusColor'],
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            scan['confidence'],
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 26),

            /// 💡 PRO TIPS (tappable, cycling)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Text(
                'Pro Tips',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GestureDetector(
                onTap: () =>
                    setState(() => _tipIndex = (_tipIndex + 1) % tips.length),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2E8B84).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              tips[_tipIndex]['icon'],
                              color: const Color(0xFF2E8B84),
                              size: 16,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            tips[_tipIndex]['title'],
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2E8B84).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              tips[_tipIndex]['tag'],
                              style: const TextStyle(
                                fontSize: 9,
                                color: Color(0xFF2E8B84),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        tips[_tipIndex]['text'],
                        style: const TextStyle(
                          fontSize: 13,
                          height: 1.5,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'Tap for next tip  ${_tipIndex + 1}/${tips.length}',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 120),
          ],
        ),
      ),
    );
  }
}

/// ⚡ QUICK ACTION BUTTON
class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 📊 STAT ITEM
class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white60,
            fontSize: 11,
            height: 1.3,
          ),
        ),
      ],
    );
  }
}

/// Vertical divider for stats
class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 40,
      color: Colors.white.withOpacity(0.2),
    );
  }
}