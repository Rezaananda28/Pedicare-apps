import 'package:flutter/material.dart';
import 'package:apps_pedicare/views/dashboard/dashboard.dart';

class KlinikPage extends StatefulWidget {
  const KlinikPage({super.key});

  @override
  State<KlinikPage> createState() => _KlinikPageState();
}

class _KlinikPageState extends State<KlinikPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 250,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/klinik.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 20,
                  left: 10,
                  child: SafeArea(
                    child: MouseRegion(
                      cursor:
                          SystemMouseCursors
                              .click, // cursor jadi jari saat hover
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 28,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Dashboard(),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: const Text(
                'KLINIK KELUARGA',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const TabBar(
              labelColor: Colors.black,
              indicatorColor: Colors.blue,
              tabs: [
                Tab(text: "Pedicare"),
                Tab(text: "Klinik"),
                Tab(text: "Operasional"),
              ],
            ),
            const Expanded(
              child: TabBarView(
                children: [
                  // Tab Pedicare
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.local_hospital, color: Colors.blue),
                              SizedBox(width: 10),
                              Text(
                                "PEDICARE",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          Text(
                            "PEDICARE merupakan singkatan dari Patient Digital Care, yang berarti kepedulian terhadap pasien melalui layanan digital. Aplikasi ini dirancang untuk memudahkan pasien dalam membuat janji temu dengan dokter secara online, langsung melalui ponsel, tanpa perlu datang dan mengantri di klinik. Dengan PEDICARE, pasien dapat melakukan reservasi dari mana saja dan kapan saja, sehingga pengalaman berobat menjadi lebih praktis, cepat, dan efisien.\n\nAplikasi ini dibangun oleh Reza Ananda, mahasiswa dari Universitas Muhammadiyah Sumatera Utara, sebagai bentuk kontribusi dalam pemanfaatan teknologi digital untuk meningkatkan pelayanan kesehatan.",
                            textAlign: TextAlign.justify,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Tab Klinik
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: SingleChildScrollView(
                      child: Text(
                        "Klinik Keluarga merupakan fasilitas layanan kesehatan yang menyediakan berbagai bentuk pengobatan untuk seluruh anggota keluarga, mulai dari anak-anak hingga lansia. Klinik ini hadir sebagai tempat berobat yang nyaman, terjangkau, dan terpercaya, dengan tujuan memberikan pelayanan medis yang holistik dan berkualitas.\n\nDengan dukungan tenaga medis profesional dan fasilitas yang memadai, Klinik Keluarga melayani pemeriksaan umum, konsultasi kesehatan, imunisasi, pengobatan ringan, hingga rujukan medis jika diperlukan. Klinik ini menjadi solusi ideal bagi keluarga yang ingin mendapatkan pelayanan kesehatan secara cepat dan mudah di lingkungan yang bersahabat.",
                        textAlign: TextAlign.justify,
                        style: TextStyle(height: 1.5),
                      ),
                    ),
                  ),

                  // Tab Operasional
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Nama : Klinik Keluarga"),
                        SizedBox(height: 4),
                        Text("Alamat : Jl Tanjung Anom"),
                        SizedBox(height: 4),
                        Text("HP : 08123456789"),
                        SizedBox(height: 16),
                        Text(
                          "Jam Operasional :",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 4),
                        Text("Hari : Senin - Sabtu"),
                        Text("Pukul : 08.00 - 20.00"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
