import 'package:flutter/material.dart';
import '../common/login.dart';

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


