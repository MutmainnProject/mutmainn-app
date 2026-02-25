import 'package:flutter/material.dart';
import '../common/settings.dart';
import '../common/help.dart';
import 'adminTrackBus.dart';
import 'parents-students.dart';
import 'alerts.dart';
import '../common/colorStyle.dart';
import '../common/emergency.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  int _selectedIndex = 0;

  // ✅ Admin ما يقدر يتصل إلا إذا جاء Alert
  bool _adminCanCall = false;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      AdminHomeContent(
        onAlertTriggered: () {
          setState(() => _adminCanCall = true);
        },
      ),
      const ParentsStudentsPage(),
      EmergencyPage(
        canCall: _adminCanCall,
      ),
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
            _bottomAction(1, Icons.groups_rounded, "STUDENTS"),
            _bottomAction(2, Icons.warning_amber_rounded, "EMERGENCY"),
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

class AdminHomeContent extends StatefulWidget {
  final VoidCallback onAlertTriggered;

  const AdminHomeContent({super.key, required this.onAlertTriggered});

  @override
  State<AdminHomeContent> createState() => _AdminHomeContentState();
}

class _AdminHomeContentState extends State<AdminHomeContent> {
  int _currentBus = 3;
  final int _maxBuses = 6;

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
      errorBuilder: (c, e, s) => const Icon(Icons.bus_alert, size: 70),
    ),
  ],
),
const SizedBox(height: 10),

          /// 🔔 Alerts
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome Back Admin!",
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

              /// ✅ هنا السحر
              GestureDetector(
                onTap: () async {
                  final result = await Navigator.push<bool>(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AdminAlertsPage(),
                    ),
                  );

                  // ✅ إذا ضغط Alert → فعل الاتصال
                  if (result == true) {
                    widget.onAlertTriggered();
                  }
                },
                child: const Icon(Icons.notifications_active, size: 50),
              ),
            ],
          ),

          const SizedBox(height: 25),

          _sectionTitle("Today's Overview:"),
          const SizedBox(height: 10),
          _overviewCard(
            "BUSES ARRIVED: 5/6\nSTUDENTS ARRIVED: 27/30\nACTIVE DRIVERS: 6",
          ),

          const SizedBox(height: 25),

          _sectionTitle("Heart Rate Monitor Section:"),
          const SizedBox(height: 10),

          _heartRateWithArrows(context),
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

  Widget _overviewCard(String text) {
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

  Widget _heartRateWithArrows(BuildContext context) {
    return Row(
      children: [
        if (_currentBus > 1)
          IconButton(
            icon: const Icon(Icons.navigate_before, size: 40),
            onPressed: () => setState(() => _currentBus--),
          )
        else
          const SizedBox(width: 40),

        Expanded(child: _heartRateCard(context)),

        if (_currentBus < _maxBuses)
          IconButton(
            icon: const Icon(Icons.navigate_next, size: 40),
            onPressed: () => setState(() => _currentBus++),
          )
        else
          const SizedBox(width: 40),
      ],
    );
  }

  Widget _heartRateCard(BuildContext context) {
    return Container(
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
              Text(
                "BUS #$_currentBus",
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
              ),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          AdminTrackBusPage(busId: "#$_currentBus"),
                    ),
                  );
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFBDE7FF), Color(0xFFCFA3FF)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "TRACK BUS",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Icon(Icons.cached, size: 40, color: Colors.grey),
          const SizedBox(height: 15),
          const Text(
            "HEART RATE: 76 BPM\nSTATUS: NORMAL",
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}