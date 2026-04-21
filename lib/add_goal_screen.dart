import 'package:flutter/material.dart';

class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() => _AddGoalScreenState();
}

class _AddGoalScreenState extends State<AddGoalScreen> {
  // Alat untuk menangkap ketikan pengguna
  final TextEditingController nameController = TextEditingController();
  final TextEditingController targetController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F9FF),
      appBar: AppBar(
        title: const Text(
          'Impian Baru ✨',
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF01579B)),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF01579B)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Mau nabung buat apa nih?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF01579B))),
            const SizedBox(height: 8),
            TextField(
              controller: nameController, // Sambungkan ke controller
              decoration: InputDecoration(
                hintText: 'Contoh: Tiket Konser',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 20),
            
            const Text('Target harganya berapa?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF01579B))),
            const SizedBox(height: 8),
            TextField(
              controller: targetController, // Sambungkan ke controller
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Contoh: 1500000',
                prefixText: 'Rp ', 
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 40),
            
            SizedBox(
              width: double.infinity, 
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  // Cek apakah input tidak kosong
                  if (nameController.text.isNotEmpty && targetController.text.isNotEmpty) {
                    // Bungkus data menjadi format Map (Kamus)
                    Map<String, dynamic> newGoalData = {
                      'title': nameController.text,
                      'target': int.parse(targetController.text),
                      'saved': 0, // Tabungan awal selalu 0
                    };
                    
                    // Kembali ke beranda sambil membawa data baru
                    Navigator.pop(context, newGoalData);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF81D4FA),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Mulai Nabung', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF01579B))),
              ),
            ),
          ],
        ),
      ),
    );
  }
}