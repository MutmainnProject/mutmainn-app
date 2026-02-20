import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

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
              children: [

                /// Top Row (logo + back)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset('assets/images/logo.png', width: 60),
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// Table Header
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text("Status", style: TextStyle(fontWeight: FontWeight.bold))),
                      Expanded(child: Text("Date", style: TextStyle(fontWeight: FontWeight.bold))),
                      Expanded(child: Text("Time", style: TextStyle(fontWeight: FontWeight.bold))),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                /// Arrival Row
                _statusRow("Arrival", "10/12/2025", "6:00 am"),

                /// Departure Row
                _statusRow("Departure", "10/12/2025", "7:00 am"),

                const Spacer(),

                const Text(
                  "Important: It will be updated weekly!",
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _statusRow(String status, String date, String time) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
      ),
      child: Row(
        children: [
          Expanded(child: Text(status)),
          Expanded(child: Text(date)),
          Expanded(child: Text(time)),
        ],
      ),
    );
  }
}
