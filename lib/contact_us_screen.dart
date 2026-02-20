import 'package:flutter/material.dart';
import 'package:mutmainn_app/notifications_screen.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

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

                /// Top row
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

                const SizedBox(height: 30),

                /// Call us
                _contactItem(
                  icon: Icons.phone,
                  text: "Call us",
                  onTap: () {},
                ),

                const SizedBox(height: 30),

                /// Chat us
                _contactItem(
                  icon: Icons.chat_bubble_outline,
                  text: "Chat us",
                  onTap: () {},
                ),

                const SizedBox(height: 30),

                /// Email
                _contactItem(
                  icon: Icons.email_outlined,
                  text: "Send Email",
                  onTap: () {},
                ),

                const SizedBox(height: 40),

                /// Info Box
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.55),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "We’re more than happy to help you during the weekdays from 6:00 am to 3:00 pm",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF5B6CFF),
                    ),
                  ),
                ),

                const Spacer(),

                /// Back
                Center(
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

  static Widget _contactItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white.withOpacity(0.6),
            child: Icon(icon, size: 28, color: Colors.black87),
          ),
          const SizedBox(width: 20),
          Text(
            text,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: Color(0xFF5B6CFF),
            ),
          ),
        ],
      ),
    );
  }
}
