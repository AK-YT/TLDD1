// import 'package:flutter/material.dart';
// import 'package:project/core/theme.dart';
// import 'package:project/screens/splash/splash_screen.dart';

// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(const TomatoLeafApp());
// }

// class TomatoLeafApp extends StatelessWidget {
//   const TomatoLeafApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Tomato Leaf Disease Detection',
//       theme: AppTheme.lightTheme,
//       home: const SplashScreen(),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:project/core/theme.dart';
import 'package:project/screens/splash/splash_screen.dart';

// ✅ IMPORT your real screens here:
import 'package:project/screens/history/history_screen.dart';
import 'package:project/screens/chat/chat_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TomatoLeafApp());
}

class TomatoLeafApp extends StatelessWidget {
  const TomatoLeafApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tomato Leaf Disease Detection',
      theme: AppTheme.lightTheme,

      // ✅ Named routes your HomeScreen uses
      routes: {
        '/history': (_) => const HistoryScreen(),
        '/chat': (_) => const ChatScreen(),
      },

      home: const SplashScreen(),
    );
  }
}