// import 'package:flutter/material.dart';
// import 'package:project/core/app_state.dart';
// import 'register.dart';

// class LoginScreen extends StatefulWidget {
//   final VoidCallback? onLoginSuccess; // ✅ optional callback

//   const LoginScreen({super.key, this.onLoginSuccess});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _email = TextEditingController();
//   final _pass = TextEditingController();
//   bool _obscure = true;

//   @override
//   void dispose() {
//     _email.dispose();
//     _pass.dispose();
//     super.dispose();
//   }

//   void _doLogin() {
//     AppState.instance.login();
//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(const SnackBar(content: Text("Login Successful")));

//     if (widget.onLoginSuccess != null) {
//       // ✅ Called when pushed from upload screen — pop back
//       widget.onLoginSuccess!();
//     }
//     // ✅ If no callback (opened from Profile tab),
//     // ValueListenableBuilder handles the rebuild automatically
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF4F7F2),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             /// 🔝 HEADER
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.fromLTRB(20, 64, 20, 36),
//               decoration: const BoxDecoration(
//                 color: Color(0xFF0E3B2E),
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(32),
//                   bottomRight: Radius.circular(32),
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.12),
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(Icons.eco, color: Colors.white, size: 36),
//                   ),
//                   const SizedBox(height: 16),
//                   const Text(
//                     'TOMATO LEAF DISEASE',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.w800,
//                       letterSpacing: 2,
//                     ),
//                   ),
//                   const Text(
//                     'DETECTION',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.w800,
//                       letterSpacing: 2,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   const Text(
//                     'Sign in to continue',
//                     style: TextStyle(
//                       color: Colors.white54,
//                       fontSize: 13,
//                       letterSpacing: 1,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             Padding(
//               padding: const EdgeInsets.all(24),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 8),

//                   /// Welcome card
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(16),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.04),
//                           blurRadius: 8,
//                           offset: const Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: Row(
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           decoration: BoxDecoration(
//                             color: const Color(0xFF0E3B2E).withOpacity(0.08),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: const Icon(
//                             Icons.waving_hand_outlined,
//                             color: Color(0xFF0E3B2E),
//                             size: 22,
//                           ),
//                         ),
//                         const SizedBox(width: 14),
//                         const Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Welcome Back!',
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w700,
//                                   fontSize: 15,
//                                 ),
//                               ),
//                               SizedBox(height: 2),
//                               Text(
//                                 'Login to continue disease detection',
//                                 style: TextStyle(
//                                   color: Colors.black45,
//                                   fontSize: 12,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 24),

//                   const _FieldLabel(text: 'EMAIL'),
//                   const SizedBox(height: 8),
//                   _InputField(
//                     controller: _email,
//                     hint: 'you@example.com',
//                     icon: Icons.email_outlined,
//                   ),

//                   const SizedBox(height: 18),

//                   const _FieldLabel(text: 'PASSWORD'),
//                   const SizedBox(height: 8),
//                   _InputField(
//                     controller: _pass,
//                     hint: '••••••••',
//                     icon: Icons.lock_outline,
//                     obscure: _obscure,
//                     suffixIcon: IconButton(
//                       icon: Icon(
//                         _obscure ? Icons.visibility_off : Icons.visibility,
//                         color: Colors.grey,
//                         size: 20,
//                       ),
//                       onPressed: () => setState(() => _obscure = !_obscure),
//                     ),
//                   ),

//                   const SizedBox(height: 10),
//                   Align(
//                     alignment: Alignment.centerRight,
//                     child: TextButton(
//                       onPressed: () {},
//                       style: TextButton.styleFrom(
//                         padding: EdgeInsets.zero,
//                         minimumSize: Size.zero,
//                         tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                       ),
//                       child: const Text(
//                         'Forgot Password?',
//                         style: TextStyle(
//                           color: Color(0xFF2E8B84),
//                           fontSize: 12,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 24),

//                   SizedBox(
//                     width: double.infinity,
//                     height: 54,
//                     child: ElevatedButton(
//                       onPressed: _doLogin,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF0E3B2E),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         elevation: 0,
//                       ),
//                       child: const Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(Icons.login, color: Colors.white, size: 18),
//                           SizedBox(width: 8),
//                           Text(
//                             'SIGN IN',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 15,
//                               fontWeight: FontWeight.w700,
//                               letterSpacing: 1,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   Row(
//                     children: [
//                       Expanded(child: Divider(color: Colors.grey.shade300)),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 12),
//                         child: Text(
//                           'or',
//                           style: TextStyle(
//                             color: Colors.grey.shade400,
//                             fontSize: 12,
//                           ),
//                         ),
//                       ),
//                       Expanded(child: Divider(color: Colors.grey.shade300)),
//                     ],
//                   ),

//                   const SizedBox(height: 20),

//                   GestureDetector(
//                     onTap: () => Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (_) => const RegisterScreen()),
//                     ),
//                     child: Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(16),
//                         border: Border.all(
//                           color: const Color(0xFF2E8B84),
//                           width: 1.5,
//                         ),
//                       ),
//                       child: const Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(
//                             Icons.person_add_outlined,
//                             color: Color(0xFF2E8B84),
//                             size: 18,
//                           ),
//                           SizedBox(width: 8),
//                           Text(
//                             "Don't have an account?  ",
//                             style: TextStyle(
//                               color: Colors.black54,
//                               fontSize: 13,
//                             ),
//                           ),
//                           Text(
//                             'Register',
//                             style: TextStyle(
//                               color: Color(0xFF2E8B84),
//                               fontWeight: FontWeight.w700,
//                               fontSize: 13,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 32),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// ─── Shared Widgets ──────────────────────────────────────────────────────────

// class _InputField extends StatelessWidget {
//   final TextEditingController controller;
//   final String hint;
//   final IconData icon;
//   final bool obscure;
//   final Widget? suffixIcon;

//   const _InputField({
//     required this.controller,
//     required this.hint,
//     required this.icon,
//     this.obscure = false,
//     this.suffixIcon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.04),
//             blurRadius: 6,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: TextField(
//         controller: controller,
//         obscureText: obscure,
//         style: const TextStyle(fontSize: 14),
//         decoration: InputDecoration(
//           prefixIcon: Icon(icon, color: const Color(0xFF2E8B84), size: 20),
//           hintText: hint,
//           hintStyle: const TextStyle(color: Colors.black26, fontSize: 13),
//           suffixIcon: suffixIcon,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(14),
//             borderSide: BorderSide(color: Colors.grey.shade200),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(14),
//             borderSide: BorderSide(color: Colors.grey.shade200),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(14),
//             borderSide: const BorderSide(color: Color(0xFF2E8B84), width: 1.5),
//           ),
//           contentPadding: const EdgeInsets.symmetric(
//             horizontal: 16,
//             vertical: 16,
//           ),
//           filled: true,
//           fillColor: Colors.white,
//         ),
//       ),
//     );
//   }
// }

// class _FieldLabel extends StatelessWidget {
//   final String text;
//   const _FieldLabel({required this.text});

//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       text,
//       style: const TextStyle(
//         fontSize: 11,
//         fontWeight: FontWeight.w700,
//         color: Colors.black45,
//         letterSpacing: 1,
//       ),
//     );
//   }
// }























// import 'package:flutter/material.dart';
// import 'package:project/core/app_state.dart';
// import 'register.dart';
// import '../../services/auth_service.dart'; // ✅ adjust path if needed

// class LoginScreen extends StatefulWidget {
//   final VoidCallback? onLoginSuccess; // optional callback

//   const LoginScreen({super.key, this.onLoginSuccess});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _email = TextEditingController();
//   final _pass = TextEditingController();
//   bool _obscure = true;
//   bool _loading = false;

//   @override
//   void dispose() {
//     _email.dispose();
//     _pass.dispose();
//     super.dispose();
//   }

//   Future<void> _doLogin() async {
//     final email = _email.text.trim();
//     final pass = _pass.text;

//     if (email.isEmpty || pass.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Email and password are required")),
//       );
//       return;
//     }

//     setState(() => _loading = true);
//     try {
//       await AuthService.login(email: email, password: pass);

//       // ✅ keep your existing app state behavior
//       AppState.instance.login();

//       if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Login Successful")),
//       );

//       if (widget.onLoginSuccess != null) {
//         widget.onLoginSuccess!();
//       } else {
//         // If you navigate somewhere after login, do it here.
//         // If your Root/Profile listens to AppState, it will auto update.
//         Navigator.pop(context);
//       }
//     } catch (e) {
//       if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
//       );
//     } finally {
//       if (mounted) setState(() => _loading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF4F7F2),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             /// HEADER
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.fromLTRB(20, 64, 20, 36),
//               decoration: const BoxDecoration(
//                 color: Color(0xFF0E3B2E),
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(32),
//                   bottomRight: Radius.circular(32),
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.12),
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(Icons.eco, color: Colors.white, size: 36),
//                   ),
//                   const SizedBox(height: 16),
//                   const Text(
//                     'TOMATO LEAF DISEASE',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.w800,
//                       letterSpacing: 2,
//                     ),
//                   ),
//                   const Text(
//                     'DETECTION',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.w800,
//                       letterSpacing: 2,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   const Text(
//                     'Sign in to continue',
//                     style: TextStyle(
//                       color: Colors.white54,
//                       fontSize: 13,
//                       letterSpacing: 1,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             Padding(
//               padding: const EdgeInsets.all(24),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 8),

//                   /// Welcome card
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(16),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.04),
//                           blurRadius: 8,
//                           offset: const Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: Row(
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           decoration: BoxDecoration(
//                             color: const Color(0xFF0E3B2E).withOpacity(0.08),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: const Icon(
//                             Icons.waving_hand_outlined,
//                             color: Color(0xFF0E3B2E),
//                             size: 22,
//                           ),
//                         ),
//                         const SizedBox(width: 14),
//                         const Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Welcome Back!',
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w700,
//                                   fontSize: 15,
//                                 ),
//                               ),
//                               SizedBox(height: 2),
//                               Text(
//                                 'Login to continue disease detection',
//                                 style: TextStyle(
//                                   color: Colors.black45,
//                                   fontSize: 12,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 24),

//                   const _FieldLabel(text: 'EMAIL'),
//                   const SizedBox(height: 8),
//                   _InputField(
//                     controller: _email,
//                     hint: 'you@example.com',
//                     icon: Icons.email_outlined,
//                   ),

//                   const SizedBox(height: 18),

//                   const _FieldLabel(text: 'PASSWORD'),
//                   const SizedBox(height: 8),
//                   _InputField(
//                     controller: _pass,
//                     hint: '••••••••',
//                     icon: Icons.lock_outline,
//                     obscure: _obscure,
//                     suffixIcon: IconButton(
//                       icon: Icon(
//                         _obscure ? Icons.visibility_off : Icons.visibility,
//                         color: Colors.grey,
//                         size: 20,
//                       ),
//                       onPressed: () => setState(() => _obscure = !_obscure),
//                     ),
//                   ),

//                   const SizedBox(height: 10),
//                   Align(
//                     alignment: Alignment.centerRight,
//                     child: TextButton(
//                       onPressed: () {},
//                       style: TextButton.styleFrom(
//                         padding: EdgeInsets.zero,
//                         minimumSize: Size.zero,
//                         tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                       ),
//                       child: const Text(
//                         'Forgot Password?',
//                         style: TextStyle(
//                           color: Color(0xFF2E8B84),
//                           fontSize: 12,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 24),

//                   SizedBox(
//                     width: double.infinity,
//                     height: 54,
//                     child: ElevatedButton(
//                       onPressed: _loading ? null : _doLogin,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF0E3B2E),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         elevation: 0,
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           if (_loading) ...[
//                             const SizedBox(
//                               width: 18,
//                               height: 18,
//                               child: CircularProgressIndicator(strokeWidth: 2),
//                             ),
//                             const SizedBox(width: 10),
//                           ] else ...[
//                             const Icon(Icons.login, color: Colors.white, size: 18),
//                             const SizedBox(width: 8),
//                           ],
//                           const Text(
//                             'SIGN IN',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 15,
//                               fontWeight: FontWeight.w700,
//                               letterSpacing: 1,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 20),

//                   Row(
//                     children: [
//                       Expanded(child: Divider(color: Colors.grey.shade300)),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 12),
//                         child: Text(
//                           'or',
//                           style: TextStyle(
//                             color: Colors.grey.shade400,
//                             fontSize: 12,
//                           ),
//                         ),
//                       ),
//                       Expanded(child: Divider(color: Colors.grey.shade300)),
//                     ],
//                   ),

//                   const SizedBox(height: 20),

//                   GestureDetector(
//                     onTap: () => Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (_) => const RegisterScreen()),
//                     ),
//                     child: Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(16),
//                         border: Border.all(
//                           color: const Color(0xFF2E8B84),
//                           width: 1.5,
//                         ),
//                       ),
//                       child: const Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(
//                             Icons.person_add_outlined,
//                             color: Color(0xFF2E8B84),
//                             size: 18,
//                           ),
//                           SizedBox(width: 8),
//                           Text(
//                             "Don't have an account?  ",
//                             style: TextStyle(
//                               color: Colors.black54,
//                               fontSize: 13,
//                             ),
//                           ),
//                           Text(
//                             'Register',
//                             style: TextStyle(
//                               color: Color(0xFF2E8B84),
//                               fontWeight: FontWeight.w700,
//                               fontSize: 13,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 32),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _InputField extends StatelessWidget {
//   final TextEditingController controller;
//   final String hint;
//   final IconData icon;
//   final bool obscure;
//   final Widget? suffixIcon;

//   const _InputField({
//     required this.controller,
//     required this.hint,
//     required this.icon,
//     this.obscure = false,
//     this.suffixIcon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.04),
//             blurRadius: 6,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: TextField(
//         controller: controller,
//         obscureText: obscure,
//         style: const TextStyle(fontSize: 14),
//         decoration: InputDecoration(
//           prefixIcon: Icon(icon, color: const Color(0xFF2E8B84), size: 20),
//           hintText: hint,
//           hintStyle: const TextStyle(color: Colors.black26, fontSize: 13),
//           suffixIcon: suffixIcon,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(14),
//             borderSide: BorderSide(color: Colors.grey.shade200),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(14),
//             borderSide: BorderSide(color: Colors.grey.shade200),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(14),
//             borderSide: const BorderSide(color: Color(0xFF2E8B84), width: 1.5),
//           ),
//           contentPadding: const EdgeInsets.symmetric(
//             horizontal: 16,
//             vertical: 16,
//           ),
//           filled: true,
//           fillColor: Colors.white,
//         ),
//       ),
//     );
//   }
// }

// class _FieldLabel extends StatelessWidget {
//   final String text;
//   const _FieldLabel({required this.text});

//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       text,
//       style: const TextStyle(
//         fontSize: 11,
//         fontWeight: FontWeight.w700,
//         color: Colors.black45,
//         letterSpacing: 1,
//       ),
//     );
//   }
// }













import 'package:flutter/material.dart';
import 'package:project/core/app_state.dart';
import 'register.dart';
import '../../services/auth_service.dart'; // ✅ adjust path if needed

class LoginScreen extends StatefulWidget {
  final VoidCallback? onLoginSuccess; // optional callback

  const LoginScreen({super.key, this.onLoginSuccess});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _obscure = true;
  bool _loading = false;

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  Future<void> _doLogin() async {
    final email = _email.text.trim();
    final pass = _pass.text;

    if (email.isEmpty || pass.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email and password are required")),
      );
      return;
    }

    setState(() => _loading = true);

    try {
      // ✅ Backend login (saves token + user info in AuthService)
      await AuthService.login(email: email, password: pass);

      // ✅ Notify app listeners (Profile tab rebuilds automatically)
      AppState.instance.login();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login Successful")),
      );

      // ✅ If a caller wants a callback (ex: upload page), call it and stop
      if (widget.onLoginSuccess != null) {
        widget.onLoginSuccess!();
        return;
      }

      // ✅ IMPORTANT: DO NOT pop blindly (causes black screen)
      // Only pop if this LoginScreen was pushed onto the Navigator stack.
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      } else {
        // If it’s rendered inside Profile tab (not pushed),
        // do nothing — ProfileScreen will rebuild from AppState.
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst('Exception: ', ''),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F2),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 64, 20, 36),
              decoration: const BoxDecoration(
                color: Color(0xFF0E3B2E),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.eco, color: Colors.white, size: 36),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'TOMATO LEAF DISEASE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                    ),
                  ),
                  const Text(
                    'DETECTION',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Sign in to continue',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 13,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),

                  /// Welcome card
                  Container(
                    padding: const EdgeInsets.all(16),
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
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0E3B2E).withOpacity(0.08),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.waving_hand_outlined,
                            color: Color(0xFF0E3B2E),
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome Back!',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Login to continue disease detection',
                                style: TextStyle(
                                  color: Colors.black45,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  const _FieldLabel(text: 'EMAIL'),
                  const SizedBox(height: 8),
                  _InputField(
                    controller: _email,
                    hint: 'you@example.com',
                    icon: Icons.email_outlined,
                  ),

                  const SizedBox(height: 18),

                  const _FieldLabel(text: 'PASSWORD'),
                  const SizedBox(height: 8),
                  _InputField(
                    controller: _pass,
                    hint: '••••••••',
                    icon: Icons.lock_outline,
                    obscure: _obscure,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscure ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey,
                        size: 20,
                      ),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                  ),

                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(
                          color: Color(0xFF2E8B84),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _loading ? null : _doLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0E3B2E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (_loading) ...[
                            const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                            const SizedBox(width: 10),
                          ] else ...[
                            const Icon(Icons.login, color: Colors.white, size: 18),
                            const SizedBox(width: 8),
                          ],
                          const Text(
                            'SIGN IN',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(child: Divider(color: Colors.grey.shade300)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          'or',
                          style: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Expanded(child: Divider(color: Colors.grey.shade300)),
                    ],
                  ),

                  const SizedBox(height: 20),

                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const RegisterScreen()),
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFF2E8B84),
                          width: 1.5,
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.person_add_outlined,
                            color: Color(0xFF2E8B84),
                            size: 18,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Don't have an account?  ",
                            style: TextStyle(
                              color: Colors.black54,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            'Register',
                            style: TextStyle(
                              color: Color(0xFF2E8B84),
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscure;
  final Widget? suffixIcon;

  const _InputField({
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: TextField(
        controller: controller,
        obscureText: obscure,
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: const Color(0xFF2E8B84), size: 20),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.black26, fontSize: 13),
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF2E8B84), width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: Colors.black45,
        letterSpacing: 1,
      ),
    );
  }
}