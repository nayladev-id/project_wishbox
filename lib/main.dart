import 'package:flutter/material.dart';
import 'splash_screen.dart';

void main() {
  runApp(const WishBoxApp());
}

class WishBoxApp extends StatelessWidget {
  const WishBoxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WishBox',
      theme: ThemeData(
        // Menggunakan biru pastel sebagai dasar tema
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB3E5FC), 
          primary: const Color(0xFF81D4FA),
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}