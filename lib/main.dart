import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const VroomDriverApp());
}

class VroomDriverApp extends StatelessWidget {
  const VroomDriverApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vroom Driver',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const LoginScreen(),
    );
  }
}