import 'package:flutter/material.dart';
import 'login_screen.dart';

void main() {
  runApp(const MutmainnApp());
}

class MutmainnApp extends StatelessWidget {
  const MutmainnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}


