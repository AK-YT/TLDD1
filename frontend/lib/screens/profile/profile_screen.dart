// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:project/core/app_state.dart';
// import '../login and reg/login.dart';

// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});

//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends State<ProfileScreen> {
//   File? _profileImage;
//   final ImagePicker _picker = ImagePicker();

//   /// 📸 Show bottom sheet to choose Camera or Gallery
//   void _showImagePickerOptions() {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (_) => SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Profile Photo',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF0E3B2E),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Row(
//                 children: [
//                   /// 📷 Camera option
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () {
//                         Navigator.pop(context);
//                         _pickImage(ImageSource.camera);
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFF4F7F2),
//                           borderRadius: BorderRadius.circular(14),
//                           border: Border.all(color: const Color(0xFF2E8B84)),
//                         ),
//                         child: const Column(
//                           children: [
//                             Icon(
//                               Icons.camera_alt,
//                               color: Color(0xFF2E8B84),
//                               size: 30,
//                             ),
//                             SizedBox(height: 8),
//                             Text(
//                               'Camera',
//                               style: TextStyle(
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w600,
//                                 color: Color(0xFF2E8B84),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 16),

//                   /// 🖼️ Gallery option
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () {
//                         Navigator.pop(context);
//                         _pickImage(ImageSource.gallery);
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFF4F7F2),
//                           borderRadius: BorderRadius.circular(14),
//                           border: Border.all(color: const Color(0xFF2E8B84)),
//                         ),
//                         child: const Column(
//                           children: [
//                             Icon(
//                               Icons.photo_library,
//                               color: Color(0xFF2E8B84),
//                               size: 30,
//                             ),
//                             SizedBox(height: 8),
//                             Text(
//                               'Gallery',
//                               style: TextStyle(
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w600,
//                                 color: Color(0xFF2E8B84),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),

//               /// 🗑️ Remove option (only if image is set)
//               if (_profileImage != null) ...[
//                 const SizedBox(height: 12),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.pop(context);
//                     setState(() => _profileImage = null);
//                   },
//                   child: Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFFFF0F0),
//                       borderRadius: BorderRadius.circular(14),
//                       border: Border.all(color: Colors.redAccent),
//                     ),
//                     child: const Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           Icons.delete_outline,
//                           color: Colors.redAccent,
//                           size: 20,
//                         ),
//                         SizedBox(width: 8),
//                         Text(
//                           'Remove Photo',
//                           style: TextStyle(
//                             fontSize: 13,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.redAccent,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],

//               const SizedBox(height: 8),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   /// 🖼️ Pick image from source
//   Future<void> _pickImage(ImageSource source) async {
//     try {
//       final XFile? picked = await _picker.pickImage(
//         source: source,
//         imageQuality: 85,
//         maxWidth: 512,
//         maxHeight: 512,
//       );
//       if (picked != null) {
//         setState(() => _profileImage = File(picked.path));
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Could not pick image: $e')));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final appState = AppState.instance;

//     return ValueListenableBuilder<bool>(
//       valueListenable: appState.isLoggedIn,
//       builder: (context, loggedIn, _) {
//         if (!loggedIn) {
//           return const LoginScreen();
//         }

//         return Scaffold(
//           backgroundColor: const Color(0xFFF4F7F2),
//           body: Column(
//             children: [
//               /// 🔝 HEADER
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.fromLTRB(20, 36, 20, 28),
//                 decoration: const BoxDecoration(
//                   color: Color(0xFF0E3B2E),
//                   borderRadius: BorderRadius.only(
//                     bottomLeft: Radius.circular(28),
//                     bottomRight: Radius.circular(28),
//                   ),
//                 ),
//                 child: const Column(
//                   children: [
//                     Icon(Icons.eco, color: Colors.white, size: 32),
//                     SizedBox(height: 10),
//                     Text(
//                       'YOUR PROFILE',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.w700,
//                         letterSpacing: 1,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 28),

//               /// 👤 PROFILE AVATAR with upload
//               GestureDetector(
//                 onTap: _showImagePickerOptions,
//                 child: Stack(
//                   children: [
//                     Container(
//                       height: 110,
//                       width: 110,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         border: Border.all(
//                           color: const Color(0xFF2E8B84),
//                           width: 3,
//                         ),
//                       ),
//                       child: ClipOval(
//                         child: _profileImage != null
//                             /// ✅ Show picked image
//                             ? Image.file(
//                                 _profileImage!,
//                                 fit: BoxFit.cover,
//                                 width: 110,
//                                 height: 110,
//                               )
//                             /// 🔘 Default placeholder
//                             : const CircleAvatar(
//                                 backgroundColor: Color(0xFFE0E0E0),
//                                 child: Icon(
//                                   Icons.person,
//                                   size: 46,
//                                   color: Colors.grey,
//                                 ),
//                               ),
//                       ),
//                     ),

//                     /// ✏️ Edit badge
//                     Positioned(
//                       bottom: 4,
//                       right: 4,
//                       child: Container(
//                         height: 32,
//                         width: 32,
//                         decoration: const BoxDecoration(
//                           color: Color(0xFF2E8B84),
//                           shape: BoxShape.circle,
//                         ),
//                         child: const Icon(
//                           Icons.edit,
//                           size: 16,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 14),

//               /// 👤 USER INFO
//               const Text(
//                 'Logged In User',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//               ),
//               const SizedBox(height: 4),
//               const Text(
//                 'dummy@email.com',
//                 style: TextStyle(fontSize: 12, color: Colors.grey),
//               ),

//               const SizedBox(height: 22),

//               /// 📊 STATS
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 40),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: const [
//                     _ProfileStat(value: '42', label: 'SCANS'),
//                     _ProfileStat(value: '12', label: 'REPORTS'),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 30),

//               /// ⚙️ OPTIONS
//               Expanded(
//                 child: ListView(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   children: [
//                     const _ProfileTile(
//                       icon: Icons.person_outline,
//                       title: 'Account Settings',
//                     ),
//                     const _ProfileTile(
//                       icon: Icons.notifications_none,
//                       title: 'Notifications',
//                     ),
//                     const _ProfileTile(
//                       icon: Icons.workspace_premium_outlined,
//                       title: 'Subscription Plan',
//                       subtitle: 'Premium active',
//                     ),
//                     const _ProfileTile(
//                       icon: Icons.help_outline,
//                       title: 'Help & Support',
//                     ),
//                     _ProfileTile(
//                       icon: Icons.logout,
//                       title: 'Log Out',
//                       isLogout: true,
//                       onTap: () {
//                         appState.logout();
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(content: Text("Logged out")),
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// /// 📊 STAT WIDGET
// class _ProfileStat extends StatelessWidget {
//   final String value;
//   final String label;

//   const _ProfileStat({required this.value, required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           value,
//           style: const TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.w700,
//             color: Color(0xFF2E8B84),
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 11,
//             letterSpacing: 1,
//             color: Colors.grey,
//           ),
//         ),
//       ],
//     );
//   }
// }

// /// ⚙️ LIST TILE
// class _ProfileTile extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String? subtitle;
//   final bool isLogout;
//   final VoidCallback? onTap;

//   const _ProfileTile({
//     required this.icon,
//     required this.title,
//     this.subtitle,
//     this.isLogout = false,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(14),
//         ),
//         child: Row(
//           children: [
//             Icon(
//               icon,
//               color: isLogout ? Colors.redAccent : const Color(0xFF2E8B84),
//             ),
//             const SizedBox(width: 14),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                       color: isLogout ? Colors.redAccent : Colors.black,
//                     ),
//                   ),
//                   if (subtitle != null) ...[
//                     const SizedBox(height: 2),
//                     Text(
//                       subtitle!,
//                       style: const TextStyle(fontSize: 11, color: Colors.grey),
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//             const Icon(Icons.chevron_right, color: Colors.grey),
//           ],
//         ),
//       ),
//     );
//   }
// }







































// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:project/core/app_state.dart';
// import '../login and reg/login.dart';
// import '../../services/auth_service.dart'; // ✅ adjust path if needed

// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});

//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends State<ProfileScreen> {
//   File? _profileImage;
//   final ImagePicker _picker = ImagePicker();

//   /// 📸 Show bottom sheet to choose Camera or Gallery
//   void _showImagePickerOptions() {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (_) => SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Profile Photo',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w700,
//                   color: Color(0xFF0E3B2E),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Row(
//                 children: [
//                   /// 📷 Camera option
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () {
//                         Navigator.pop(context);
//                         _pickImage(ImageSource.camera);
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFF4F7F2),
//                           borderRadius: BorderRadius.circular(14),
//                           border: Border.all(color: const Color(0xFF2E8B84)),
//                         ),
//                         child: const Column(
//                           children: [
//                             Icon(
//                               Icons.camera_alt,
//                               color: Color(0xFF2E8B84),
//                               size: 30,
//                             ),
//                             SizedBox(height: 8),
//                             Text(
//                               'Camera',
//                               style: TextStyle(
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w600,
//                                 color: Color(0xFF2E8B84),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 16),

//                   /// 🖼️ Gallery option
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () {
//                         Navigator.pop(context);
//                         _pickImage(ImageSource.gallery);
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFF4F7F2),
//                           borderRadius: BorderRadius.circular(14),
//                           border: Border.all(color: const Color(0xFF2E8B84)),
//                         ),
//                         child: const Column(
//                           children: [
//                             Icon(
//                               Icons.photo_library,
//                               color: Color(0xFF2E8B84),
//                               size: 30,
//                             ),
//                             SizedBox(height: 8),
//                             Text(
//                               'Gallery',
//                               style: TextStyle(
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w600,
//                                 color: Color(0xFF2E8B84),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),

//               /// 🗑️ Remove option (only if image is set)
//               if (_profileImage != null) ...[
//                 const SizedBox(height: 12),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.pop(context);
//                     setState(() => _profileImage = null);
//                   },
//                   child: Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFFFF0F0),
//                       borderRadius: BorderRadius.circular(14),
//                       border: Border.all(color: Colors.redAccent),
//                     ),
//                     child: const Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           Icons.delete_outline,
//                           color: Colors.redAccent,
//                           size: 20,
//                         ),
//                         SizedBox(width: 8),
//                         Text(
//                           'Remove Photo',
//                           style: TextStyle(
//                             fontSize: 13,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.redAccent,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],

//               const SizedBox(height: 8),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   /// 🖼️ Pick image from source
//   Future<void> _pickImage(ImageSource source) async {
//     try {
//       final XFile? picked = await _picker.pickImage(
//         source: source,
//         imageQuality: 85,
//         maxWidth: 512,
//         maxHeight: 512,
//       );
//       if (picked != null) {
//         setState(() => _profileImage = File(picked.path));
//       }
//     } catch (e) {
//       if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Could not pick image: $e')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final appState = AppState.instance;

//     return ValueListenableBuilder<bool>(
//       valueListenable: appState.isLoggedIn,
//       builder: (context, loggedIn, _) {
//         if (!loggedIn) {
//           // ✅ Keep your behavior: show login page inside profile tab
//           return const LoginScreen();
//         }

//         final displayName = (AuthService.userName?.trim().isNotEmpty ?? false)
//             ? AuthService.userName!.trim()
//             : 'Logged In User';

//         final displayEmail = (AuthService.userEmail?.trim().isNotEmpty ?? false)
//             ? AuthService.userEmail!.trim()
//             : '—';

//         return Scaffold(
//           backgroundColor: const Color(0xFFF4F7F2),
//           body: Column(
//             children: [
//               /// 🔝 HEADER
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.fromLTRB(20, 36, 20, 28),
//                 decoration: const BoxDecoration(
//                   color: Color(0xFF0E3B2E),
//                   borderRadius: BorderRadius.only(
//                     bottomLeft: Radius.circular(28),
//                     bottomRight: Radius.circular(28),
//                   ),
//                 ),
//                 child: const Column(
//                   children: [
//                     Icon(Icons.eco, color: Colors.white, size: 32),
//                     SizedBox(height: 10),
//                     Text(
//                       'YOUR PROFILE',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.w700,
//                         letterSpacing: 1,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 28),

//               /// 👤 PROFILE AVATAR with upload
//               GestureDetector(
//                 onTap: _showImagePickerOptions,
//                 child: Stack(
//                   children: [
//                     Container(
//                       height: 110,
//                       width: 110,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         border: Border.all(
//                           color: const Color(0xFF2E8B84),
//                           width: 3,
//                         ),
//                       ),
//                       child: ClipOval(
//                         child: _profileImage != null
//                             ? Image.file(
//                                 _profileImage!,
//                                 fit: BoxFit.cover,
//                                 width: 110,
//                                 height: 110,
//                               )
//                             : const CircleAvatar(
//                                 backgroundColor: Color(0xFFE0E0E0),
//                                 child: Icon(
//                                   Icons.person,
//                                   size: 46,
//                                   color: Colors.grey,
//                                 ),
//                               ),
//                       ),
//                     ),

//                     /// ✏️ Edit badge
//                     Positioned(
//                       bottom: 4,
//                       right: 4,
//                       child: Container(
//                         height: 32,
//                         width: 32,
//                         decoration: const BoxDecoration(
//                           color: Color(0xFF2E8B84),
//                           shape: BoxShape.circle,
//                         ),
//                         child: const Icon(
//                           Icons.edit,
//                           size: 16,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 14),

//               /// 👤 USER INFO (✅ real)
//               Text(
//                 displayName,
//                 style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 displayEmail,
//                 style: const TextStyle(fontSize: 12, color: Colors.grey),
//               ),

//               const SizedBox(height: 22),

//               /// 📊 STATS (still dummy — keep UI same)
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 40),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: const [
//                     _ProfileStat(value: '42', label: 'SCANS'),
//                     _ProfileStat(value: '12', label: 'REPORTS'),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 30),

//               /// ⚙️ OPTIONS
//               Expanded(
//                 child: ListView(
//                   padding: const EdgeInsets.symmetric(horizontal: 20),
//                   children: [
//                     const _ProfileTile(
//                       icon: Icons.person_outline,
//                       title: 'Account Settings',
//                     ),
//                     const _ProfileTile(
//                       icon: Icons.notifications_none,
//                       title: 'Notifications',
//                     ),
//                     const _ProfileTile(
//                       icon: Icons.workspace_premium_outlined,
//                       title: 'Subscription Plan',
//                       subtitle: 'Premium active',
//                     ),
//                     const _ProfileTile(
//                       icon: Icons.help_outline,
//                       title: 'Help & Support',
//                     ),
//                     _ProfileTile(
//                       icon: Icons.logout,
//                       title: 'Log Out',
//                       isLogout: true,
//                       onTap: () async {
//                         await AuthService.logout(); // ✅ clear token + stored user
//                         appState.logout(); // ✅ update UI state

//                         if (!mounted) return;
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(content: Text("Logged out")),
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// /// 📊 STAT WIDGET
// class _ProfileStat extends StatelessWidget {
//   final String value;
//   final String label;

//   const _ProfileStat({required this.value, required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           value,
//           style: const TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.w700,
//             color: Color(0xFF2E8B84),
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 11,
//             letterSpacing: 1,
//             color: Colors.grey,
//           ),
//         ),
//       ],
//     );
//   }
// }

// /// ⚙️ LIST TILE
// class _ProfileTile extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String? subtitle;
//   final bool isLogout;
//   final VoidCallback? onTap;

//   const _ProfileTile({
//     required this.icon,
//     required this.title,
//     this.subtitle,
//     this.isLogout = false,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(14),
//         ),
//         child: Row(
//           children: [
//             Icon(
//               icon,
//               color: isLogout ? Colors.redAccent : const Color(0xFF2E8B84),
//             ),
//             const SizedBox(width: 14),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                       color: isLogout ? Colors.redAccent : Colors.black,
//                     ),
//                   ),
//                   if (subtitle != null) ...[
//                     const SizedBox(height: 2),
//                     Text(
//                       subtitle!,
//                       style: const TextStyle(fontSize: 11, color: Colors.grey),
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//             const Icon(Icons.chevron_right, color: Colors.grey),
//           ],
//         ),
//       ),
//     );
//   }
// }




















import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:project/core/app_state.dart';
import '../login and reg/login.dart';
import '../../services/auth_service.dart';

import 'edit_profile_screen.dart';
import 'change_password_screen.dart';
import 'about_faq_screen.dart';
import 'terms_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Profile Photo',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0E3B2E),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        _pickImage(ImageSource.camera);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF4F7F2),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFF2E8B84)),
                        ),
                        child: const Column(
                          children: [
                            Icon(Icons.camera_alt, color: Color(0xFF2E8B84), size: 30),
                            SizedBox(height: 8),
                            Text(
                              'Camera',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2E8B84),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        _pickImage(ImageSource.gallery);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF4F7F2),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFF2E8B84)),
                        ),
                        child: const Column(
                          children: [
                            Icon(Icons.photo_library, color: Color(0xFF2E8B84), size: 30),
                            SizedBox(height: 8),
                            Text(
                              'Gallery',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2E8B84),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (_profileImage != null) ...[
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                    setState(() => _profileImage = null);
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0F0),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.redAccent),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Remove Photo',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? picked = await _picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 512,
        maxHeight: 512,
      );
      if (picked != null) setState(() => _profileImage = File(picked.path));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not pick image: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppState.instance;

    return ValueListenableBuilder<bool>(
      valueListenable: appState.isLoggedIn,
      builder: (context, loggedIn, _) {
        if (!loggedIn) return const LoginScreen();

        final displayName = (AuthService.userName?.trim().isNotEmpty ?? false)
            ? AuthService.userName!.trim()
            : 'Logged In User';

        final displayEmail = (AuthService.userEmail?.trim().isNotEmpty ?? false)
            ? AuthService.userEmail!.trim()
            : '—';

        return Scaffold(
          backgroundColor: const Color(0xFFF4F7F2),
          body: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 36, 20, 28),
                decoration: const BoxDecoration(
                  color: Color(0xFF0E3B2E),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(28),
                    bottomRight: Radius.circular(28),
                  ),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.eco, color: Colors.white, size: 32),
                    SizedBox(height: 10),
                    Text(
                      'YOUR PROFILE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              GestureDetector(
                onTap: _showImagePickerOptions,
                child: Stack(
                  children: [
                    Container(
                      height: 110,
                      width: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFF2E8B84), width: 3),
                      ),
                      child: ClipOval(
                        child: _profileImage != null
                            ? Image.file(_profileImage!, fit: BoxFit.cover, width: 110, height: 110)
                            : const CircleAvatar(
                                backgroundColor: Color(0xFFE0E0E0),
                                child: Icon(Icons.person, size: 46, color: Colors.grey),
                              ),
                      ),
                    ),
                    Positioned(
                      bottom: 4,
                      right: 4,
                      child: Container(
                        height: 32,
                        width: 32,
                        decoration: const BoxDecoration(
                          color: Color(0xFF2E8B84),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.edit, size: 16, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              Text(displayName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(displayEmail, style: const TextStyle(fontSize: 12, color: Colors.grey)),

              const SizedBox(height: 22),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    _ProfileStat(value: '42', label: 'SCANS'),
                    _ProfileStat(value: '12', label: 'REPORTS'),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    _ProfileTile(
                      icon: Icons.person_outline,
                      title: 'Edit Profile',
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const EditProfileScreen()),
                        );
                        if (mounted) setState(() {});
                      },
                    ),
                    _ProfileTile(
                      icon: Icons.lock_outline,
                      title: 'Change Password',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ChangePasswordScreen()),
                      ),
                    ),
                    _ProfileTile(
                      icon: Icons.info_outline,
                      title: 'About & FAQ',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AboutFaqScreen()),
                      ),
                    ),
                    _ProfileTile(
                      icon: Icons.description_outlined,
                      title: 'Terms of Service',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const TermsScreen()),
                      ),
                    ),
                    // const _ProfileTile(
                    //   icon: Icons.help_outline,
                    //   title: 'Help & Support',
                    // ),
                    _ProfileTile(
                      icon: Icons.logout,
                      title: 'Log Out',
                      isLogout: true,
                      onTap: () async {
                        await AuthService.logout();
                        appState.logout();
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Logged out")),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String value;
  final String label;
  const _ProfileStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF2E8B84),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 11, letterSpacing: 1, color: Colors.grey),
        ),
      ],
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final bool isLogout;
  final VoidCallback? onTap;

  const _ProfileTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.isLogout = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
        child: Row(
          children: [
            Icon(icon, color: isLogout ? Colors.redAccent : const Color(0xFF2E8B84)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isLogout ? Colors.redAccent : Colors.black,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(subtitle!, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                  ],
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}