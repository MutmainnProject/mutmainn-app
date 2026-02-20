import 'package:flutter/material.dart';
import 'package:mutmainn_app/contact_us_screen.dart';
import 'package:mutmainn_app/notifications_screen.dart';

class TrackChildScreen extends StatelessWidget {
  const TrackChildScreen({super.key});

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
                    IconButton(
                      icon: const Icon(Icons.notifications_none, size: 30),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                          );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                const Text(
                  "Track Your Child",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF5B6CFF),
                  ),
                ),

                const SizedBox(height: 18),

                // Card
                Expanded(
                  child: Center(
                    child: Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(maxWidth: 420),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.55),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 220,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: const Icon(Icons.map, size: 90, color: Colors.black54),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            "Google Map Tracker",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF5B6CFF),
                            ),
                          ),
                          const SizedBox(height: 14),
                          _gradientButton(
                            text: "CONTACT US",
                            onPressed: () {
                              debugPrint("CONTACT US tapped");
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => ContactUsScreen()),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // Back (اختياري)
                Align(
                  alignment: Alignment.center,
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Back"),
                  ),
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
      width: 220,
      height: 52,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(colors: [Color(0xFFB7E3FF), Color(0xFFCFA9FF)]),
        boxShadow: const [BoxShadow(blurRadius: 14, offset: Offset(0, 8), color: Colors.black26)],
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
          style: const TextStyle(letterSpacing: 2, fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white),
        ),
      ),
    );
  }
}
