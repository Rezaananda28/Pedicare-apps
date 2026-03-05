import 'package:flutter/material.dart';
import 'package:apps_pedicare/views/dashboard/home/jadwal.dart';

class SuksesJanji extends StatelessWidget {
  const SuksesJanji({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 80),

            // Checkmark icon (sebagai ilustrasi)
            Container(
              width: 140,
              height: 140,
              decoration: const BoxDecoration(
                color: Color(0xFFFFF1E5),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(
                  Icons.verified, // Ikon centang
                  size: 60,
                  color: Colors.orange,
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Judul
            const Text(
              'Janji Berobat Berhasil!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            // Deskripsi
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0, vertical: 10),
              child: Text(
                'Kamu telah berhasil membuat janji dengan dokter, '
                'Terima kasih telah mempercayakan layanan kesehatan kepada kami!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ),

            const SizedBox(
              height: 60,
            ), // Gantikan Spacer agar tombol tidak terlalu ke bawah
            // Tombol Lihat Jadwal
            SizedBox(
              width: 160,
              height: 40,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const JadwalPage()),
                  );
                },
                child: const Text(
                  'LIHAT JADWAL',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),

            const SizedBox(
              height: 40,
            ), // Tambahkan sedikit jarak bawah agar tidak terlalu nempel
          ],
        ),
      ),
    );
  }
}
