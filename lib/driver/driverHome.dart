import 'package:flutter/material.dart';
import '../common/settings.dart';
import '../common/help.dart';
import '../common/colorStyle.dart';

// ✅ NEW: routes page from driver folder
import 'routes.dart';

class DriverHomeScreen extends StatefulWidget {
  const DriverHomeScreen({super.key});

  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> {
  int _selectedIndex = 0; // ✅ default Home

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const DriverMainContent(),
      const ManuallyCallingScreen(),
      const DriverRoutesPage(), // ✅ now from routes.dart
      const HelpScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: AppColors.mainGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(child: pages[_selectedIndex]),
              _buildCustomBottomBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCustomBottomBar() {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        height: 80,
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.5),
          borderRadius: BorderRadius.circular(40),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _bottomAction(0, Icons.home, "HOME"),
            _bottomAction(1, Icons.warning_amber_rounded, "EMERGENCY"),
            _bottomAction(2, Icons.alt_route_rounded, "ROUTES"),
            _bottomAction(3, Icons.info_outline, "HELP"),
            _bottomAction(4, Icons.settings_outlined, "SETTINGS"),
          ],
        ),
      ),
    );
  }

  Widget _bottomAction(int index, IconData icon, String label) {
    final bool isSel = _selectedIndex == index;

    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.black, size: isSel ? 32 : 28),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

// ===================== HOME CONTENT =====================

class DriverMainContent extends StatelessWidget {
  const DriverMainContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        children: [
          const SizedBox(height: 10),

          // ✅ Logo top-right
          Row(
            children: [
              const Spacer(),
              Image.asset(
                'assets/images/logo.png',
                width: 70,
                height: 70,
                fit: BoxFit.contain,
                errorBuilder: (c, e, s) =>
                    const Icon(Icons.bus_alert, size: 70),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome Back Driver!",
                    style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFF5B6CFF),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "DAY: MONDAY\nDATE: 10/12/2025",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              SizedBox(width: 50),
            ],
          ),

          const SizedBox(height: 25),

          _sectionTitle("Driver Card Info:"),
          const SizedBox(height: 10),
          _infoCard(
            "BUS NUMBER: 24\nSTATUS: FROM HOME TO SCHOOL\nSTUDENTS: 20/24",
          ),

          const SizedBox(height: 25),

          _sectionTitle("Heart Rate Monitor Section:"),
          const SizedBox(height: 10),
          _heartRateLiveCameraCard(),

          const SizedBox(height: 25),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          color: Color(0xFF5B6CFF),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _infoCard(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFBDE7FF).withOpacity(0.7),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          height: 1.6,
        ),
      ),
    );
  }

  Widget _heartRateLiveCameraCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFBDE7FF).withOpacity(0.7),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          Container(
            height: 170,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.55),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withOpacity(0.6)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.videocam_rounded, size: 48, color: Colors.black54),
                SizedBox(height: 8),
                Text(
                  "LIVE CAMERA VIEW (DRIVER)",
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            "HEART RATE: 76 BPM\nSTATUS: NORMAL",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

// ===================== EMERGENCY =====================

class ManuallyCallingScreen extends StatelessWidget {
  const ManuallyCallingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        children: [
          const SizedBox(height: 10),
          Row(
            children: [
              const Spacer(),
              Image.asset(
                'assets/images/logo.png',
                width: 70,
                height: 70,
                fit: BoxFit.contain,
                errorBuilder: (c, e, s) =>
                    const Icon(Icons.bus_alert, size: 70),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Manually Calling:",
              style: TextStyle(
                fontSize: 20,
                color: Color(0xFF5B6CFF),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 20),
          _callButton("NAJM"),
          _callButton("911"),
          _callButton("Ambulance"),
          _callButton("Civil Defense"),
          const SizedBox(height: 20),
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
        child: Text(
          text,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}