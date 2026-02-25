import 'package:flutter/material.dart';
import '../common/colorStyle.dart';

class FaceSuccessScreen extends StatelessWidget {
  const FaceSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const titleColor = Color(0xFF1F2A64); // ✅ لون جديد للعنوان (أغمق)

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity, // ✅ يغطي كامل الجوال
        decoration: BoxDecoration(
          gradient: AppColors.mainGradient, // ✅ نفس التطبيق
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 🔝 Top bar: arrow left + logo right
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Spacer(),
                    Image.asset(
                      'assets/images/logo.png',
                      width: 70,
                      height: 70,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                const Text(
                  "Secure Access Granted!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: titleColor, // ✅ لون موحّد جديد
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "NOW VERIFIED, EASY ACCESS WITH FACE ID.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 24),

                // ✅ Verified card (مربع/مرتب)
                Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.55),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.verified,
                      size: 160,
                      color: Colors.green,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  "WE VALUE YOUR PRIVACY. REST ASSURED, WE HANDLE\nYOUR DATA WITH UTMOST CARE.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.black54,
                    height: 1.3,
                  ),
                ),

                const SizedBox(height: 8),

                TextButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Learn more page will be added later")),
                    );
                  },
                  child: const Text(
                    "LEARN MORE",
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.w900,
                      color: Colors.black87,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                _gradientButton(
                  text: "PROCEED TO ADD\nSTUDENT PAGE",
                  onPressed: () {
                    // ✅ يرجّعك للـ AddStudent + يرجّع true (Face ID done)
                    // يفترض الستاك: AddStudent -> FaceId -> FaceCapture -> FaceSuccess
                    Navigator.pop(context, true); // close FaceSuccess (return true)
                    Navigator.pop(context, true); // close FaceCapture (bubble true)
                    Navigator.pop(context, true); // close FaceId (bubble true to AddStudent)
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

  static Widget _gradientButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 240,
      height: 58,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [Color(0xFFBDE7FF), Color(0xFFCFA3FF)], // ✅ نفس Settings
        ),
        border: Border.all(color: Colors.white70, width: 1.2),
        boxShadow: const [
          BoxShadow(
            blurRadius: 12,
            offset: Offset(0, 6),
            color: Colors.black26,
          )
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
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }
}