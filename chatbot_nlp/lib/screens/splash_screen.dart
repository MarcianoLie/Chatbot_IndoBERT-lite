import 'dart:async';
import 'package:flutter/material.dart';
import 'chat_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    // Durasi splash 2 detik sebelum pindah ke ChatScreen
    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ChatScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Bisa ganti ke kuning Unpad
      body: Center(
        child: Image.asset(
          'assets/images/logo-unpad.webp',
          width: 180,       // Perbesar sesuai selera
          height: 180,
        ),
      ),
    );
  }
}
