import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:apps_pedicare/views/dashboard/dashboard.dart';

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      body: Stack(
        children: [
          // Konten scrollable
          user == null
              ? const Center(child: Text("Anda belum login."))
              : StreamBuilder<QuerySnapshot>(
                stream:
                    FirebaseFirestore.instance
                        .collection('janji')
                        .where('pasienId', isEqualTo: user.uid)
                        .orderBy('tanggal', descending: true)
                        .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  }

                  final data = snapshot.data?.docs ?? [];

                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Gambar header
                        Container(
                          width: double.infinity,
                          height: 150,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/riwayat1.JPG'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            'Riwayat',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        if (data.isEmpty)
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Text("Belum ada riwayat janji."),
                          )
                        else
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            itemCount: data.length,
                            separatorBuilder:
                                (_, __) => const SizedBox(height: 15),
                            itemBuilder: (context, index) {
                              final janji =
                                  data[index].data() as Map<String, dynamic>;

                              final dokter = janji['dokter'] ?? '-';
                              final tanggal = janji['tanggal'] ?? '-';
                              final waktu = janji['waktu'] ?? '-';
                              final layanan = janji['layanan'] ?? '-';
                              final keluhan = janji['keluhan'] ?? '-';
                              final status = janji['status'] ?? 'menunggu';

                              Color statusColor;
                              if (status.toLowerCase() == 'selesai') {
                                statusColor = Colors.green;
                              } else if (status.toLowerCase() == 'dibatalkan') {
                                statusColor = Colors.red;
                              } else {
                                statusColor = Colors.orange;
                              }

                              return _buildScheduleCard(
                                doctorName: dokter,
                                date: tanggal,
                                time: waktu,
                                layanan: layanan,
                                keluhan: keluhan,
                                status: status.toUpperCase(),
                                statusColor: statusColor,
                              );
                            },
                          ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  );
                },
              ),

          // Tombol kembali yang menempel
          Positioned(
            top: 30,
            left: 10,
            child: SafeArea(
              child: CircleAvatar(
                backgroundColor: Colors.black45,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Dashboard(),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleCard({
    required String doctorName,
    required String date,
    required String time,
    required String layanan,
    required String keluhan,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                doctorName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Jadwal : $date',
                style: const TextStyle(fontSize: 14, color: Colors.black54),
              ),
              Text(
                'Pukul : $time',
                style: const TextStyle(fontSize: 14, color: Colors.black54),
              ),
              Text(
                'Layanan : $layanan',
                style: const TextStyle(fontSize: 14, color: Colors.black54),
              ),
              Text(
                'Keluhan : $keluhan',
                style: const TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                status,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: statusColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
