import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'track_child_screen.dart';
import 'notifications_screen.dart';
import 'add_student_screen.dart';
import 'settings_screen.dart';
import 'help_screen.dart';

class ParentHomeScreen extends StatelessWidget {
  const ParentHomeScreen({super.key});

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

                const SizedBox(height: 10),
                const Text(
                  "Welcome Back Parent!",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF5B6CFF),
                  ),
                ),

                const SizedBox(height: 18),
                const Text(
                  "DAY: MONDAY\nDATE: 10/12/2025",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.3,
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 18),

                // Student card title + add student button
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        "Student Card Info:",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF5B6CFF),
                          ),
                          overflow: TextOverflow.ellipsis,
                          ),
                          ),
                          
                    const SizedBox(width: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const AddStudentScreen()),
                          );
                        }, 
                        
        icon: const Icon(Icons.add, size: 18),
        label: const Text("ADD STUDENT"),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white.withOpacity(0.45),
          foregroundColor: Colors.black87,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
        ),
      ),
    ),
  ],
),


                const SizedBox(height: 12),

                // Student card
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.55),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 32,
                        child: Icon(Icons.face, size: 34),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("STATUS:", style: TextStyle(fontWeight: FontWeight.w900)),
                            Text("ARRIVED TO SCHOOL", style: TextStyle(fontWeight: FontWeight.w700)),
                            SizedBox(height: 10),
                            Text("ABDULAZIZ", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                            Text("GRADE 2", style: TextStyle(fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          // TODO: Edit student later
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.chevron_right, size: 30),
                        onPressed: () {
                          // TODO: next student later
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),
                const Text(
                  "Today's Trip Summary:",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF5B6CFF),
                  ),
                ),
                const SizedBox(height: 10),

                // Trip summary box
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.55),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: const [
                          Expanded(
                            child: Text(
                              "HOME TO SCHOOL:\n\nDEPARTURE: 6:00AM\nARRIVAL: 7:00AM\nBUS: #24\nDRIVER: AHMAD",
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              "SCHOOL TO HOME:\n\nDEPARTURE: 12:03PM\nARRIVAL: 12:55PM\nBUS: #21\nDRIVER: MOHAMMED",
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _gradientButton(
                        text: "TRACK CHILD",
                        onPressed: () {
                          Navigator.push(
                           context,
                           MaterialPageRoute(builder: (_) => const TrackChildScreen()),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // Logout (يرجع لصفحة اللوقن ويمنع الرجوع بالباك)
                Align(
                  alignment: Alignment.center,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (route) => false,
                      );
                    },
                    child: const Text("Logout"),
                  ),
                ),

                // مساحة عشان ما يلتصق آخر شي بالـ bottom bar
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),

      // Bottom nav ثابت
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.35),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.warning_amber_rounded, "EMERGENCY", onTap: () {}),
            _navItem(Icons.home, "HOME", onTap: () {}),
            _navItem(Icons.settings, "SETTINGS", onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const SettingsScreen()),
  );
}),

            _navItem(Icons.info_outline, "HELP", onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const HelpScreen()),
  );
}),

          ],
        ),
      ),
    );
  }

  static Widget _navItem(IconData icon, String label, {required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
        ],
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
        boxShadow: const [
          BoxShadow(
            blurRadius: 14,
            offset: Offset(0, 8),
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
          style: const TextStyle(
            letterSpacing: 2,
            fontSize: 16,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
