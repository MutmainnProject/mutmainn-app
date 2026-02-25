import 'package:flutter/material.dart';
import '../common/colorStyle.dart';
import 'faceCapture.dart';

class FaceIdScreen extends StatelessWidget {
  const FaceIdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const titleColor = Color(0xFF2E3A8C);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: AppColors.mainGradient, // ✅ نفس كل التطبيق
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔝 Top bar: سهم يسار + لوقو يمين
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

                const SizedBox(height: 18),

                const Text(
                  "Face ID",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: titleColor, // ✅ لون موحّد
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "VERIFY YOUR IDENTITY",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 40),

                Center(
                  child: Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.55),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.face_retouching_natural,
                      size: 140,
                      color: Colors.black87,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                const Center(
                  child: Text(
                    "WE WILL GUIDE YOU\nTHROUGH EACH STEP",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: Colors.black87,
                    ),
                  ),
                ),

                const SizedBox(height: 150),

                Center(
                  child: _gradientButton(
                    text: "START",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FaceCaptureScreen(),
                        ),
                      );
                    },
                  ),
                ),

                const Spacer(),

                // ✅ لا يوجد Back button تحت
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
      width: 160,
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [Color(0xFFBDE7FF), Color(0xFFCFA3FF)], // ✅ نفس Settings
        ),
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
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }
}