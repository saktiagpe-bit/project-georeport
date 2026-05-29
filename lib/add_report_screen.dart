import 'package:flutter/material.dart';


class AddReportScreen extends StatefulWidget {
  const AddReportScreen({super.key});

  @override
  State<AddReportScreen> createState() => _AddReportScreenState();
}

class _AddReportScreenState extends State<AddReportScreen> {
  
  //fungsi buat dijalanin pas tombol kirim di paling bawah diklik
  void _submitLaporan() {
    //mnculin notifikasi hijau kalau laporan sukses
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Laporan berhasil dikirim!'), backgroundColor: Color(0xFF10B981)),
    );
    //habis notif muncul, otomatis nutup halaman dan balik ke halaman home
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A64F2),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white), // icon panah balik
          // kalau icon back di pojok kiri atas diklik, dia bakal nutup form dan balik ke HomeScreen
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Buat Laporan Baru', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        elevation: 0,
      ),

      // biar halamannya bisa discroll kalau layarnya kecil
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Foto Kerusakan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),

            // kotak abu buat tempat masukin foto
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.camera_alt_outlined, size: 40, color: Colors.grey), // icon kamera
                  SizedBox(height: 8),
                  Text('Tap untuk mengambil foto', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            const Text('Deskripsi Singkat', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            
            //deskripsi
            TextField(
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Jelaskan kondisi kerusakan...',
                filled: true,
                fillColor: const Color(0xFFF3F4F6),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
            
            const SizedBox(height: 32),
            
            //button kirim
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _submitLaporan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A64F2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Kirim Laporan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}