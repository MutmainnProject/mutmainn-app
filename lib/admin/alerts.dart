import 'package:flutter/material.dart';
import '../common/colorStyle.dart';

class AdminAlertsPage extends StatelessWidget {
  const AdminAlertsPage({super.key});

  List<AlertItem> get alerts => const [
        AlertItem(
          busNumber: 7,
          driverName: 'Ahmad',
          statusText: 'HEART RATE IS HIGH!',
        ),
        AlertItem(
          busNumber: 10,
          driverName: 'Mohammed',
          statusText: 'HEART RATE IS LOW!',
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          gradient: AppColors.mainGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔝 Top bar (Back + Logo)
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context, false),
                      icon: const Icon(Icons.arrow_back_ios_new_rounded),
                      color: Colors.black.withOpacity(0.75),
                    ),
                    const Spacer(),
                    Image.asset(
                      'assets/images/logo.png',
                      width: 70,
                      height: 70,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                const Text(
                  "Recent Alerts Section:",
                  style: TextStyle(
                    color: Color(0xFF2E4BD6),
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 14),

                // 📋 Alerts (tap any alert => enable admin calling)
                Expanded(
                  child: ListView.separated(
                    itemCount: alerts.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, i) {
                      final a = alerts[i];
                      return _AlertCard(
                        item: a,
                        onTap: () {
                          // ✅ رجّع true للـ AdminHome عشان يفعل emergency calling
                          Navigator.pop(context, true);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  final AlertItem item;
  final VoidCallback onTap;

  const _AlertCard({
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFBFE7F5).withOpacity(0.75),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(
            color: Colors.white.withOpacity(0.65),
            width: 1.1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                "BUS: #${item.busNumber}\n"
                "DRIVER: ${item.driverName.toUpperCase()}\n"
                "${item.statusText}",
                style: const TextStyle(
                  color: Colors.black,
                  fontFamily: "monospace",
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  height: 1.35,
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.chevron_right_rounded, size: 34),
          ],
        ),
      ),
    );
  }
}

class AlertItem {
  final int busNumber;
  final String driverName;
  final String statusText;

  const AlertItem({
    required this.busNumber,
    required this.driverName,
    required this.statusText,
  });
}