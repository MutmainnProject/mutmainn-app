import 'package:flutter/material.dart';
import 'login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top row: logo + bell
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset('assets/images/logo.png', width: 60),
                  ],
                ),

                const SizedBox(height: 40),

                // Fields mock (UI فقط)
                _fieldRow("CHANGE NAME"),
                const SizedBox(height: 18),
                _fieldRow("CHANGE PHONE"),
                const SizedBox(height: 18),
                _fieldRow("CHANGE EMAIL"),
                const SizedBox(height: 18),
                _fieldRow("CHANGE PASSWORD"),

                const SizedBox(height: 18),

                // Password requirements box
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.55),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Text(
                    "PASSWORD REQUIREMENTS 🔒\n"
                    "• AT LEAST 8 CHARACTERS\n"
                    "• INCLUDE ONE UPPERCASE LETTER (A–Z)\n"
                    "• INCLUDE ONE LOWERCASE LETTER (a–z)\n"
                    "• INCLUDE ONE NUMBER (0–9)\n"
                    "• INCLUDE ONE SPECIAL CHARACTER (e.g., ! @ # \$ %)",
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                      height: 1.35,
                    ),
                  ),
                ),

                const Spacer(),

                // LOG OUT button (مؤقت)
                _gradientButton(
                  text: "LOG OUT",
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
                    );// مؤقت: يرجع للصفحة اللي قبل
                  },
                ),

                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _fieldRow(String label) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
              color: Colors.black87,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          flex: 4,
          child: Container(
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.55),
              borderRadius: BorderRadius.circular(22),
            ),
          ),
        ),
      ],
    );
  }

  static Widget _gradientButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Center(
      child: Container(
        width: 220,
        height: 54,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            colors: [Color(0xFFBDE7FF), Color(0xFFCFA3FF)],
          ),
          boxShadow: const [
            BoxShadow(
              blurRadius: 12,
              offset: Offset(0, 6),
              color: Colors.black26,
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }
}
