import 'package:flutter/material.dart';

class DetailGoalScreen extends StatefulWidget {
  final String title;
  final int target;
  final int saved;

  const DetailGoalScreen({
    super.key, 
    required this.title, 
    required this.target, 
    required this.saved
  });

  @override
  State<DetailGoalScreen> createState() => _DetailGoalScreenState();
}

class _DetailGoalScreenState extends State<DetailGoalScreen> {
  late int currentSaved;
  late int targetPrice;

  @override
  void initState() {
    super.initState();
    currentSaved = widget.saved;
    targetPrice = widget.target;
  }

  String formatRupiah(int number) {
    String result = number.toString();
    String formatted = '';
    int count = 0;
    for (int i = result.length - 1; i >= 0; i--) {
      formatted = result[i] + formatted;
      count++;
      if (count == 3 && i != 0) {
        formatted = '.$formatted';
        count = 0;
      }
    }
    return 'Rp $formatted';
  }

  // --- POP-UP SELEBRASI YANG LEBIH ESTETIK & PROFESIONAL ---
  void _showCelebrationDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, // Tidak bisa ditutup dengan asal klik di luar kotak
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min, 
              children: [
                // Ikon Piala Estetik
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.emoji_events_rounded, size: 60, color: Colors.amber),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Target Tercapai! 🎉', 
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF01579B))
                ),
                const SizedBox(height: 12),
                Text(
                  'Luar biasa! Dana untuk ${widget.title} sudah terkumpul penuh. Apa yang ingin kamu lakukan dengan impian ini?', 
                  textAlign: TextAlign.center, 
                  style: const TextStyle(color: Colors.blueGrey, fontSize: 14, height: 1.5)
                ),
                const SizedBox(height: 28),
                
                // Tombol Hapus (Kembali bawa kode -1)
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context); // Menutup pop-up
                    Navigator.pop(context, -1); // Menutup halaman detail & kirim kode -1 ke Beranda
                  },
                  icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                  label: const Text('Hapus dari Daftar', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w600)),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    side: const BorderSide(color: Colors.redAccent),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 12),
                
                // Tombol Simpan
                ElevatedButton(
                  onPressed: () => Navigator.pop(context), // Cuma nutup pop-up
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0288D1),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  child: const Text('Simpan Sebagai Kenangan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showTopUpDialog() {
    final TextEditingController nominalController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('Tambah Tabungan 💸', style: TextStyle(color: Color(0xFF01579B), fontWeight: FontWeight.bold)),
          content: TextField(
            controller: nominalController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'Contoh: 50000',
              prefixText: 'Rp ',
              filled: true,
              fillColor: const Color(0xFFF0F9FF),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context), 
              child: const Text('Batal', style: TextStyle(color: Colors.blueGrey))
            ),
            ElevatedButton(
              onPressed: () {
                if (nominalController.text.isNotEmpty) {
                  int inputUang = int.tryParse(nominalController.text) ?? 0;
                  bool isJustAchieved = false; 

                  setState(() {
                    currentSaved += inputUang;
                    if (currentSaved >= targetPrice) {
                      currentSaved = targetPrice;
                      isJustAchieved = true; 
                    }
                  });

                  Navigator.pop(context); 

                  if (isJustAchieved) {
                    _showCelebrationDialog();
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0288D1),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('Simpan', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    double progressValue = currentSaved / targetPrice;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F9FF),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context, currentSaved), 
        ),
        title: Text(widget.title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF01579B))),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF01579B)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.blue.withValues(alpha: 0.1), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: currentSaved >= targetPrice ? Colors.green.shade50 : const Color(0xFFE1F5FE),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      currentSaved >= targetPrice ? Icons.task_alt_rounded : Icons.star_rounded, 
                      size: 60, 
                      color: currentSaved >= targetPrice ? Colors.green : const Color(0xFF0288D1)
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(widget.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF01579B))),
                  const SizedBox(height: 24),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progressValue,
                      minHeight: 12,
                      backgroundColor: const Color(0xFFE1F5FE),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        currentSaved >= targetPrice ? Colors.green : const Color(0xFF0288D1)
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(formatRupiah(currentSaved), style: TextStyle(fontWeight: FontWeight.bold, color: currentSaved >= targetPrice ? Colors.green : const Color(0xFF0288D1))),
                      Text(formatRupiah(targetPrice), style: const TextStyle(color: Colors.blueGrey)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            
            // Tombol Hijau sekarang bisa ditekan untuk memunculkan ulang menu selebrasi
            currentSaved >= targetPrice
                ? SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: _showCelebrationDialog, 
                      icon: const Icon(Icons.check_circle_rounded, color: Colors.white),
                      label: const Text('Target Tercapai!', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green, 
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        elevation: 0,
                      ),
                    ),
                  )
                : SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: _showTopUpDialog,
                      icon: const Icon(Icons.add_circle_outline_rounded, color: Colors.white),
                      label: const Text('Tambah Tabungan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0288D1),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        elevation: 2,
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}