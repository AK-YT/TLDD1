import 'package:flutter/material.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E3B2E),
        foregroundColor: Colors.white,
        title: const Text("Terms of Service"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _Card(
            title: "Terms",
            body:
                "1) Use the app for educational/agriculture support.\n"
                "2) Results are guidance, not medical advice.\n"
                "3) Do not misuse the service.\n"
                "4) You are responsible for your account security.",
          ),
          _Card(
            title: "Privacy",
            body:
                "We store only your basic account details (name/email) and chat history. "
                "Passwords are hashed and never stored in plain text.",
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final String title;
  final String body;
  const _Card({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
          const SizedBox(height: 8),
          Text(body, style: const TextStyle(color: Colors.black54, height: 1.35)),
        ],
      ),
    );
  }
}