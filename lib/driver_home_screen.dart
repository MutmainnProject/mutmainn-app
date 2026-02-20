import 'package:flutter/material.dart';
import 'settings_screen.dart'; 
import 'help_screen.dart';

class DriverHomeScreen extends StatefulWidget {
  const DriverHomeScreen({super.key});

  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> {
  int _selectedIndex = 1; 

  // القائمة اللي نادت الكلاسات الموجودة تحت في نفس الملف
  final List<Widget> _pages = [
    const ManuallyCallingScreen(), 
    const DriverMainContent(),    
    const SettingsScreen(), 
    const HelpScreen(),     
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB3E5FC), 
      body: Container(
        width: double.infinity,
        height: double.infinity, 
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE6ECFF), Color(0xFFB3E5FC)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(child: _pages[_selectedIndex]),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white.withOpacity(0.9),
        selectedItemColor: const Color(0xFF5B6CFF),
        unselectedItemColor: Colors.black54,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.warning_amber_rounded), label: 'EMERGENCY'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'HOME'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'SETTINGS'),
          BottomNavigationBarItem(icon: Icon(Icons.info_outline), label: 'HELP'),
        ],
      ),
    );
  }
}

// --- كلاس محتوى الصفحة الرئيسية (Home) ---
class DriverMainContent extends StatelessWidget {
  const DriverMainContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Image.asset('assets/images/logo.png', width: 70, errorBuilder: (c,e,s) => const Icon(Icons.bus_alert, size: 70)),
          const SizedBox(height: 10),
          const Text("Welcome Back Driver!", style: TextStyle(fontSize: 18, color: Color(0xFF5B6CFF), fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text("DAY: MONDAY\nDATE: 10/12/2025", textAlign: TextAlign.center),
          const SizedBox(height: 25),
          _sectionCard("Driver Card Info:", "BUS NUMBER: 24\nSTATUS: FROM HOME TO SCHOOL\nSTUDENTS: 20/24"),
          const SizedBox(height: 20),
          _sectionCard("Heart Rate Monitor Section:", "LIVE CAMERA VIEW (RPPG)\n\n\nHEART RATE: 76 BPM\nSTATUS: NORMAL"),
        ],
      ),
    );
  }

  Widget _sectionCard(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF5B6CFF))),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.6), borderRadius: BorderRadius.circular(25)),
          child: Text(content, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, height: 1.5, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }
}

// --- كلاس صفحة الطوارئ (Emergency) ---
class ManuallyCallingScreen extends StatelessWidget {
  const ManuallyCallingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Image.asset('assets/images/logo.png', width: 70, errorBuilder: (c,e,s) => const Icon(Icons.bus_alert, size: 70)),
          const SizedBox(height: 20),
          const Text("Manually Calling:", style: TextStyle(fontSize: 22, color: Color(0xFF5B6CFF), fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),
          _callButton("NAJM"),
          _callButton("911"),
          _callButton("Ambulance"),
          _callButton("Civil Defense"),
        ],
      ),
    );
  }

  Widget _callButton(String text) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white.withOpacity(0.7),
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 0,
        ),
        onPressed: () {},
        child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }
}