import 'package:flutter/material.dart';
import 'face_success_screen.dart'; // تأكدي اسم الملف صحيح عندك

class FaceCaptureScreen extends StatelessWidget {
  const FaceCaptureScreen({super.key});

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
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Top row: logo + bell
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset('assets/images/logo.png', width: 60),
                    IconButton(
                      icon: const Icon(Icons.notifications_none, size: 30),
                      onPressed: () {
                        // later
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                const Text(
                  "Capture Your\nUnique Essence",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF5B6CFF),
                  ),
                ),

                const SizedBox(height: 18),

                // Big icon card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 22),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.55),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Icon(
                    Icons.face_retouching_natural,
                    size: 120,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 18),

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

                const SizedBox(height: 10),

                TextButton(
                  onPressed: () {},
                  child: const Text(
                    "LEARN MORE",
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.w800,
                      color: Colors.black87,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "NEED AN ASSIST?",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: Colors.black87,
                    decoration: TextDecoration.underline,
                  ),
                ),

                const SizedBox(height: 10),

                // Call now (مؤقت)
                _gradientButton(
                  text: "CALL NOW",
                  onPressed: () {
                    // مؤقت: يوديه لواجهة الفيرفاي (FaceSuccessScreen)
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Call feature will be added later")),
                    );
                  },
                ),

                const SizedBox(height: 12),
                
                _gradientButton(
                  text: "VERIFY",
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const FaceSuccessScreen()),
                      );
                    },
                  ),


                const SizedBox(height: 16),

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

  static Widget _gradientButton({required String text, required VoidCallback onPressed}) {
    return Container(
      width: 200,
      height: 52,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(colors: [Color(0xFFB7E3FF), Color(0xFFCFA9FF)]),
        boxShadow: const [
          BoxShadow(blurRadius: 14, offset: Offset(0, 8), color: Colors.black26),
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
            fontSize: 14,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
