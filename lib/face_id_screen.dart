import 'package:flutter/material.dart';
import 'face_capture_screen.dart';

class FaceIdScreen extends StatelessWidget {
  const FaceIdScreen({super.key});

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
                const SizedBox(height: 20),

                Image.asset('assets/images/logo.png', width: 60),

                const SizedBox(height: 30),

                const Text(
                  "Face ID",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF5B6CFF),
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "VERIFY YOUR IDENTITY",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 40),

                Container(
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

                const SizedBox(height: 30),

                const Text(
                  "WE WILL GUIDE YOU\nTHROUGH EACH STEP",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 40),

                _gradientButton(
                  text: "START",
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const FaceCaptureScreen()),
                      );
                  },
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
          colors: [Color(0xFFB7E3FF), Color(0xFFCFA9FF)],
        ),
        boxShadow: const [
          BoxShadow(blurRadius: 12, offset: Offset(0, 6), color: Colors.black26)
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
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }
}
