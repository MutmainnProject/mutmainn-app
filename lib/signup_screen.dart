import 'package:flutter/material.dart';
import 'login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  String role = "Admin";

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
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Image.asset('assets/images/logo.png', width: 70),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Welcome to Mutma'inn !",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF5B6CFF),
                  ),
                ),
                const SizedBox(height: 20),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Select Your Role:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF5B6CFF)),
                  ),
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    _roleChip("Admin"),
                    const SizedBox(width: 10),
                    _roleChip("Driver"),
                    const SizedBox(width: 10),
                    _roleChip("Parent"),
                  ],
                ),

                const SizedBox(height: 22),
                _rowField("FIRST NAME"),
                const SizedBox(height: 14),
                _rowField("LAST NAME"),
                const SizedBox(height: 14),
                _rowField("ID NUMBER"),
                const SizedBox(height: 14),
                _rowField("PHONE NUMBER", hint: "+966"),
                const SizedBox(height: 14),
                _rowField("EMAIL", hint: "Example: Mutmainn@gmail.com"),
                const SizedBox(height: 14),
                _rowField("PASSWORD", obscure: true),

                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Text(
                    "PASSWORD REQUIREMENTS 🔒\n"
                    "• AT LEAST 8 CHARACTERS\n"
                    "• INCLUDE ONE UPPERCASE LETTER (A–Z)\n"
                    "• INCLUDE ONE LOWERCASE LETTER (A–Z)\n"
                    "• INCLUDE ONE NUMBER (0–9)\n"
                    "• INCLUDE ONE SPECIAL CHARACTER (E.G., ! @ # \$ %)",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),

                const SizedBox(height: 18),
                _gradientButton(
                  text: "SIGN UP",
                  onPressed: () {
                    // مؤقتًا: بعد التسجيل نرجع لصفحة اللوقن
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  },
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _roleChip(String value) {
    final isSelected = role == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => role = value),
        child: Container(
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(isSelected ? 0.75 : 0.45),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withOpacity(0.7)),
          ),
          child: Text(
            "o $value",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: isSelected ? Colors.black : Colors.black54,
            ),
          ),
        ),
      ),
    );
  }

  Widget _rowField(String label, {String hint = "", bool obscure = false}) {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: Text(
            label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 2),
          ),
        ),
        Expanded(
          flex: 6,
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.55),
              borderRadius: BorderRadius.circular(26),
            ),
            child: TextField(
              obscureText: obscure,
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  static Widget _gradientButton({required String text, required VoidCallback onPressed}) {
    return Container(
      width: 240,
      height: 54,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [Color(0xFFB7E3FF), Color(0xFFCFA9FF)],
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 14,
            offset: const Offset(0, 8),
            color: Colors.black.withOpacity(0.18),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            letterSpacing: 2,
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
