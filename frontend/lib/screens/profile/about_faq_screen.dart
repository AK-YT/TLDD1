import 'package:flutter/material.dart';

class AboutFaqScreen extends StatelessWidget {
  const AboutFaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E3B2E),
        foregroundColor: Colors.white,
        title: const Text("About & FAQ"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _Card(
            title: "About",
            body:
                "Tomato Leaf Disease Detection helps you scan leaf images and identify common tomato plant diseases.",
          ),
          _Card(
            title: "FAQ",
            body:
                "• How accurate is detection?\nIt depends on image quality and lighting.\n\n"
                "• Do you store my images?\nNo, images stay on your device unless you upload them.\n\n"
                "• Why login?\nTo save chat history and user info securely.",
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