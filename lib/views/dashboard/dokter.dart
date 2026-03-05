import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:convert';

class DokterPage extends StatelessWidget {
  const DokterPage({super.key});

  String _getTodaySchedule(Map<String, dynamic> jadwal) {
    final hari = [
      'senin',
      'selasa',
      'rabu',
      'kamis',
      'jumat',
      'sabtu',
      'minggu',
    ];
    final now = DateTime.now();
    final hariIni = hari[now.weekday - 1];

    final jam = jadwal[hariIni];
    if (jam != null && (jam as String).trim().isNotEmpty) {
      return jam;
    } else {
      return 'Tidak Hadir';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            height: 150,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bgdokter.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Dokter',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 16),
          StreamBuilder<QuerySnapshot>(
            stream:
                FirebaseFirestore.instance
                    .collection('dokter_profil')
                    .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return const Center(child: Text('Tidak ada data dokter.'));
              }

              final dokters = snapshot.data!.docs;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children:
                      dokters.map((doc) {
                        final data = doc.data() as Map<String, dynamic>;
                        final idDokter = doc.id;
                        final nama = data['nama'] ?? '-';
                        final spesialis = data['spesialis'] ?? '-';
                        final hp = data['hp'] ?? '-';
                        final foto = data['foto'] ?? '';
                        final jadwal = Map<String, dynamic>.from(
                          data['jadwal'] ?? {},
                        );

                        ImageProvider<Object> imageProvider;

                        if (foto.isEmpty) {
                          imageProvider = const AssetImage(
                            'assets/images/profile_default.png',
                          );
                        } else if (foto.startsWith('http')) {
                          imageProvider = NetworkImage(foto);
                        } else {
                          try {
                            imageProvider = MemoryImage(base64Decode(foto));
                          } catch (_) {
                            imageProvider = const AssetImage(
                              'assets/images/profile_default.png',
                            );
                          }
                        }

                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [
                              BoxShadow(color: Colors.black12, blurRadius: 4),
                            ],
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  bottomLeft: Radius.circular(12),
                                ),
                                child: Image(
                                  image: imageProvider,
                                  width: 100,
                                  height: 120,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  height: 120,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF4FC3F7),
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(12),
                                      bottomRight: Radius.circular(12),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Nama : $nama",
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        "ID : $idDokter",
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        "Layanan : $spesialis",
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        "HP : $hp",
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        "Jadwal : ${_getTodaySchedule(jadwal)}",
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                ),
              );
            },
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
