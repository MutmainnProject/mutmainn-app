import 'package:flutter/material.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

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
                const SizedBox(height: 18),
                const Text(
                  "Forget password?",
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF5B6CFF),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 34),

                _rowWithAction(
                  label: "EMAIL:",
                  hint: "",
                  actionText: "SEND OTP",
                  onActionPressed: () {
                    // TODO: send OTP logic (later)
                  },
                ),

                const SizedBox(height: 26),

                _rowWithAction(
                  label: "OTP CODE:",
                  hint: "",
                  actionText: "RESEND OTP?",
                  onActionPressed: () {
                    // TODO: resend OTP logic (later)
                  },
                ),

                const SizedBox(height: 30),

                _rowField(label: "NEW PASSWORD", hint: "", obscure: true),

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

                _rowField(label: "CONFIRM PASSWORD", hint: "", obscure: true),

                const SizedBox(height: 36),

                _gradientButton(
                  text: "PROCEED TO LOGIN PAGE",
                  onPressed: () {
                    // بما إننا جينا هنا بـ Navigator.push، نرجع للصفحة اللي قبلها (Login)
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _inputBox({String hint = "", bool obscure = false}) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.55),
        borderRadius: BorderRadius.circular(26),
      ),
      child: TextField(
        obscureText: obscure,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        ),
      ),
    );
  }

  static Widget _smallPillButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [Color(0xFFB7E3FF), Color(0xFFCFA9FF)],
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            offset: const Offset(0, 6),
            color: Colors.black12,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onPressed,
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Widget _rowWithAction({
    required String label,
    required String hint,
    required String actionText,
    required VoidCallback onActionPressed,
  }) {
    return Row(
      children: [
        SizedBox(
          width: 78,
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
        ),
        Expanded(child: _inputBox(hint: hint)),
        const SizedBox(width: 10),
        _smallPillButton(text: actionText, onPressed: onActionPressed),
      ],
    );
  }

  static Widget _rowField({
    required String label,
    required String hint,
    bool obscure = false,
  }) {
    return Row(
      children: [
        SizedBox(
          width: 150,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
            ),
          ),
        ),
        Expanded(child: _inputBox(hint: hint, obscure: obscure)),
      ],
    );
  }

  static Widget _gradientButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: double.infinity,
      height: 56,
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
          textAlign: TextAlign.center,
          style: const TextStyle(
            letterSpacing: 2,
            fontSize: 14,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
