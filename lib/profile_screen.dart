import 'package:flutter/material.dart';
import 'login_screen.dart'; // Wajib ditambahkan agar bisa memanggil Halaman Login

class ProfileScreen extends StatelessWidget {
  final String userName;
  final String userEmail;

  const ProfileScreen({
    super.key, 
    required this.userName, 
    required this.userEmail
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F9FF), 
      appBar: AppBar(
        title: const Text('Profil', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF01579B))),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF01579B)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 40),
            const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFF81D4FA),
              child: Icon(Icons.person_rounded, size: 55, color: Colors.white),
            ),
            const SizedBox(height: 16),
            
            Text(
              userName, 
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF01579B)),
            ),
            const SizedBox(height: 4),
            
            Text(
              userEmail, 
              style: const TextStyle(fontSize: 14, color: Colors.blueGrey, fontWeight: FontWeight.w500, letterSpacing: 0.5),
            ),
            const SizedBox(height: 40),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildMenuCard(icon: Icons.info_outline_rounded, title: 'Tentang WishBox', subtitle: 'Versi 1.0.0'),
                  const SizedBox(height: 12),
                  _buildMenuCard(icon: Icons.star_border_rounded, title: 'Beri Rating', subtitle: 'Dukung kami di Play Store'),
                  const SizedBox(height: 12),
                  _buildMenuCard(icon: Icons.mail_outline_rounded, title: 'Hubungi Developer', subtitle: 'Kirim masukan atau laporan bug'),
                  const SizedBox(height: 12),
                  _buildMenuCard(icon: Icons.privacy_tip_outlined, title: 'Kebijakan Privasi', subtitle: 'Ketentuan penggunaan aplikasi'),
                  
                  const SizedBox(height: 30),
                  
                  // --- TOMBOL LOGOUT BARU ---
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // Logika pushAndRemoveUntil: Pindah ke Login dan hapus semua rute sebelumnya
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                          (route) => false, 
                        );
                      },
                      icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
                      label: const Text('Keluar Akun', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.redAccent),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({required IconData icon, required String title, required String subtitle}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15), side: BorderSide(color: Colors.blue.shade100, width: 1)),
      color: Colors.white,
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: const Color(0xFFE1F5FE), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: const Color(0xFF0288D1), size: 24),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF01579B))),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.blueGrey, fontSize: 12)),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.blueGrey),
        onTap: () {},
      ),
    );
  }
}