import 'package:flutter/material.dart';
import 'settings_screen.dart';
import 'help_screen.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  int _selectedIndex = 1; // يبدأ من HOME حسب الصورة

  // القائمة الموحدة للصفحات بناءً على البار السفلي في الصورة
  final List<Widget> _pages = [
    const ManuallyCallingScreen(), // EMERGENCY (الواجهة اللي فيها 911 ونجوم)
    const AdminHomeContent(),      // HOME (الواجهة المطلوبة في الصورة)
    const SettingsScreen(),        // SETTINGS
    const HelpScreen(),            // HELP
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        child: SafeArea(
          child: Column(
            children: [
              Expanded(child: _pages[_selectedIndex]),
              _buildCustomBottomBar(),
            ],
          ),
        ),
      ),
    );
  }

  // بناء البار السفلي الموحد تماماً مثل الصورة
  Widget _buildCustomBottomBar() {
    return Container(
      height: 80,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _bottomAction(0, Icons.warning_amber_rounded, "EMERGENCY"),
          _bottomAction(1, Icons.home, "HOME"),
          _bottomAction(2, Icons.settings_outlined, "SETTINGS"),
          _bottomAction(3, Icons.info_outline, "HELP"),
        ],
      ),
    );
  }

  Widget _bottomAction(int index, IconData icon, String label) {
    bool isSel = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.black, size: isSel ? 32 : 28),
          Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black)),
        ],
      ),
    );
  }
}

// --- محتوى صفحة Admin Home المطلوبة في الصورة ---
class AdminHomeContent extends StatelessWidget {
  const AdminHomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        children: [
          const SizedBox(height: 10),
          // Logo
          Image.asset('assets/images/logo.png', width: 70, errorBuilder: (c, e, s) => const Icon(Icons.bus_alert, size: 70)),
          const SizedBox(height: 15),
          
          // Header مع أيقونة الجرس والتنبيه
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Welcome Back Admin!", style: TextStyle(fontSize: 18, color: Color(0xFF5B6CFF), fontWeight: FontWeight.bold)),
                  SizedBox(height: 15),
                  Text("DAY: MONDAY\nDATE: 10/12/2025", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16)),
                ],
              ),
              const Icon(Icons.notifications_active, color: Colors.black, size: 50),
            ],
          ),
          
          const SizedBox(height: 25),

          // Today's Overview Section
          _sectionTitle("Today's Overview:"),
          const SizedBox(height: 10),
          _overviewCard("BUSES ARRIVED: 5/6\nSTUDENTS ARRIVED: 27/30\nACTIVE DRIVERS: 6"),

          const SizedBox(height: 25),

          // Heart Rate Monitor Section
          _sectionTitle("Heart Rate Monitor Section:"),
          const SizedBox(height: 10),
          _heartRateCard(context),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(title, style: const TextStyle(fontSize: 18, color: Color(0xFF5B6CFF), fontWeight: FontWeight.bold)),
    );
  }

  Widget _overviewCard(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFBDE7FF).withOpacity(0.7),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Text(text, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, height: 1.6)),
    );
  }

  Widget _heartRateCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFBDE7FF).withOpacity(0.7),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("BUS #3", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
              // زر TRACK BUS البيضاوي المتدرج
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFFBDE7FF), Color(0xFFCFA3FF)]),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text("TRACK BUS", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // محاكاة أيقونة التحميل/النبض في الصورة
          const Icon(Icons.cached, size: 40, color: Colors.grey),
          const SizedBox(height: 15),
          const Text("HEART RATE: 76 BPM\nSTATUS: NORMAL", textAlign: TextAlign.center, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, height: 1.4)),
        ],
      ),
    );
  }
}

// واجهة الطوارئ (EMERGENCY) المطلوبة للبار السفلي
class ManuallyCallingScreen extends StatelessWidget {
  const ManuallyCallingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        const Text("Manually Calling:", style: TextStyle(fontSize: 22, color: Color(0xFF5B6CFF), fontWeight: FontWeight.bold)),
        const SizedBox(height: 30),
        _callButton("NAJM"),
        _callButton("911"),
        _callButton("Ambulance"),
        _callButton("Civil Defense"),
      ],
    );
  }
  Widget _callButton(String text) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white.withOpacity(0.8),
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        onPressed: () {},
        child: Text(text, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
      ),
    );
  }
}