import 'package:flutter/material.dart';
import 'add_goal_screen.dart';
import 'profile_screen.dart';
import 'detail_goal_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  const HomeScreen({super.key, this.userName = 'Pengguna', this.userEmail = 'user@email.com'});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Data dummy dikembalikan agar langsung terlihat desain gradient-nya
  List<Map<String, dynamic>> myGoals = [
    {'title': 'Beli HP Baru', 'target': 5000000, 'saved': 3000000},
  ];

  // --- NOTIFIKASI SNACKBAR ---
  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(fontWeight: FontWeight.bold)), 
        duration: const Duration(seconds: 2), 
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF01579B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  // --- FUNGSI TEKS MOTIVASI DINAMIS ---
  String _getMotivationalText(double progress) {
    if (progress == 0) return 'Yuk, semangat mulai nabung! 💪';
    if (progress < 0.5) return 'Awal yang bagus, teruskan! 🔥';
    if (progress < 0.8) return 'Setengah jalan lebih nih! Berjuang! ✨';
    if (progress < 1.0) return 'Dikit lagi kecapai! Gasss! 🚀';
    return 'Misi Selesai! 🎉';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F9FF), 
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hai, ${widget.userName} 👋', style: const TextStyle(fontSize: 14, color: Colors.blueGrey)),
            const Text('Target Tabunganku', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF01579B))),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: const CircleAvatar(
                backgroundColor: Color(0xFFE1F5FE),
                child: Icon(Icons.person_rounded, color: Color(0xFF0288D1)),
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen(userName: widget.userName, userEmail: widget.userEmail)));
              },
            ),
          )
        ],
      ),
      
      body: myGoals.isEmpty 
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Empty State Icon yang estetik (Celengan)
                Icon(Icons.savings_outlined, size: 100, color: Colors.blue.shade200),
                const SizedBox(height: 16),
                const Text('Celenganmu masih kosong', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF01579B))),
                const SizedBox(height: 8),
                const Text('Mulai buat target impian pertamamu\ndan wujudkan sekarang!', textAlign: TextAlign.center, style: TextStyle(color: Colors.blueGrey, fontSize: 14)),
              ],
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: myGoals.length, 
            itemBuilder: (context, index) {
              final goal = myGoals[index]; 
              double progress = goal['saved'] / goal['target']; 
              
              return GestureDetector(
                onTap: () async {
                  final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => DetailGoalScreen(title: goal['title'], target: goal['target'], saved: goal['saved'])));
                  if (result != null) {
                    setState(() {
                      if (result == -1) {
                        myGoals.removeAt(index);
                        _showSnackBar('Impian berhasil dihapus 🗑️');
                      } else {
                        myGoals[index]['saved'] = result;
                        if (result >= goal['target']) {
                          _showSnackBar('Yeay! Target tercapai! 🏆');
                        } else {
                          _showSnackBar('Tabungan bertambah! 💸');
                        }
                      }
                    });
                  }
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    // --- GRADIENT BACKGROUND ALA FINTECH ---
                    gradient: LinearGradient(
                      colors: progress >= 1.0 
                          ? [Colors.green.shade400, Colors.green.shade600] 
                          : [const Color(0xFF4FC3F7), const Color(0xFF0288D1)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: (progress >= 1.0 ? Colors.green : Colors.blue).withValues(alpha: 0.3), 
                        blurRadius: 15, 
                        offset: const Offset(0, 8)
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                            // --- TEKS MOTIVASI DINAMIS ---
                            child: Text(
                              _getMotivationalText(progress),
                              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                            ),
                          ),
                          Icon(progress >= 1.0 ? Icons.task_alt_rounded : Icons.trending_up_rounded, color: Colors.white),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(goal['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.white)),
                      const SizedBox(height: 16),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 8,
                          backgroundColor: Colors.white.withValues(alpha: 0.3),
                          valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Terkumpul ${(progress * 100).toInt()}%', style: const TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.w500)),
                          const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => const AddGoalScreen()));
          if (result != null) {
            setState(() => myGoals.add(result));
            _showSnackBar('Impian baru berhasil ditambahkan! ✨');
          }
        },
        backgroundColor: const Color(0xFF01579B), 
        elevation: 4,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text('Impian Baru', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}