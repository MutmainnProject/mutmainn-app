import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'settings_screen.dart'; // لازم تستوردين هالملفات عشان يشتغل الربط
import 'help_screen.dart';



class ParentHomeScreen extends StatelessWidget {
  const ParentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Parent Dashboard")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Welcome Parent!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            
            // نفس الأزرار للوالدين
            _parentNavButton(context, "SETTINGS", const SettingsScreen()),
            const SizedBox(height: 15),
            _parentNavButton(context, "HELP", const HelpScreen()),
            
            const SizedBox(height: 40),
            
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
              child: const Text("Logout", style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _parentNavButton(BuildContext context, String title, Widget screen) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(fixedSize: const Size(200, 50)),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => screen),
        );
      },
      child: Text(title),
    );
  }
}