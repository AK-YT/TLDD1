import 'package:flutter/material.dart';
import 'package:project/core/app_state.dart';
import '../home/home_screen.dart';
import '../history/history_screen.dart';
import '../chat/chat_screen.dart';
import '../profile/profile_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _index = 0;
  late final AppState _appState;

  @override
  void initState() {
    super.initState();
    _appState = AppState.instance;
    _appState.isLoggedIn.addListener(_onAuthChanged);
  }

  void _onAuthChanged() {
    if (!mounted) return;
    if (_appState.isLoggedIn.value == false) {
      // ✅ On logout → go back to Home
      setState(() => _index = 0);
    }
    // ✅ On login → just rebuild, ValueListenableBuilder in ProfileScreen handles it
    setState(() {});
  }

  @override
  void dispose() {
    _appState.isLoggedIn.removeListener(_onAuthChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = const [
      HomeScreen(),
      HistoryScreen(),
      ChatScreen(),
      ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1B5E20),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history_rounded),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
