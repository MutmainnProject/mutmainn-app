import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE6ECFF), Color(0xFFB3E5FC)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                const SizedBox(height: 10),

                // Boxes مثل الصورة
                _helpBox(
                  "How do I manage or adjust the\nnotification sounds and preferences\nfor the app?",
                ),
                const SizedBox(height: 22),

                _helpBox(
                  "I received an unexpected alert.\nWhat is the process for verifying\nthe information?",
                ),
                const SizedBox(height: 22),

                _helpBox(
                  "If I am offline temporarily, will I\nstill receive critical alerts once\nreconnected?",
                ),

                const Spacer(),

                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Back"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _helpBox(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      decoration: BoxDecoration(
        color: const Color(0xFF9ED6F2).withOpacity(0.65),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: Colors.black87,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Icon(Icons.keyboard_arrow_down_rounded, size: 36),
        ],
      ),
    );
  }
}
