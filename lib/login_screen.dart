import 'package:flutter/material.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Alat untuk menangkap email
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F9FF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Center(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE1F5FE),
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: Colors.blue.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 5))],
                        ),
                        child: const Icon(Icons.lock_person_rounded, size: 60, color: Color(0xFF0288D1)),
                      ),
                      const SizedBox(height: 24),
                      const Text('Selamat Datang!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF01579B))),
                      const SizedBox(height: 8),
                      const Text('Masuk untuk melihat impianmu', style: TextStyle(fontSize: 16, color: Colors.blueGrey)),
                    ],
                  ),
                ),
                const SizedBox(height: 50),

                const Text('Email', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF01579B))),
                const SizedBox(height: 8),
                TextField(
                  controller: emailController, // Sambungkan controller ke sini
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: 'nama@email.com',
                    prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFF0288D1)),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 20),

                const Text('Password', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF01579B))),
                const SizedBox(height: 8),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: 'Masukkan password',
                    prefixIcon: const Icon(Icons.lock_outline_rounded, color: Color(0xFF0288D1)),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 12),

                Align(alignment: Alignment.centerRight, child: Text('Lupa Password?', style: TextStyle(color: Colors.blue[700], fontWeight: FontWeight.w600))),
                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      // Ambil email, kalau kosong pakai nama default
                      String inputEmail = emailController.text.isNotEmpty ? emailController.text : 'tamu@wishbox.com';
                      // Ekstrak nama dari depan @
                      String extractedName = inputEmail.split('@')[0];
                      // Huruf pertama dibesarkan
                      String finalName = extractedName[0].toUpperCase() + extractedName.substring(1);

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          // Kirim data ke HomeScreen
                          builder: (context) => HomeScreen(userName: finalName, userEmail: inputEmail),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0288D1),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      elevation: 3,
                    ),
                    child: const Text('Masuk', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Belum punya akun? ', style: TextStyle(color: Colors.blueGrey)),
                    Text('Daftar Sekarang', style: TextStyle(color: Colors.blue[700], fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}