import 'package:flutter/material.dart';
import 'dart:async';
import 'login_screen.dart'; // GANTI INI: Ubah dari home_screen.dart jadi login_screen.dart

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        // GANTI INI: Arahkan ke LoginScreen
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE1F5FE), 
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.auto_awesome_motion_rounded,
              size: 100,
              // GANTI DI SINI: pakai withValues
              color: const Color(0xFF0288D1).withValues(alpha: 0.5),
            ),
            const SizedBox(height: 24),
            const Text(
              'WishBox',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w900,
                color: Color(0xFF01579B), 
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Wujudkan Impianmu ✨',
              style: TextStyle(
                fontSize: 16,
                // GANTI DI SINI JUGA: pakai withValues
                color: const Color(0xFF01579B).withValues(alpha: 0.6),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 50),
            const CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF81D4FA)),
            ),
          ],
        ),
      ),
    );
  }
}