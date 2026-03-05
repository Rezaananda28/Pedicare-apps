import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:apps_pedicare/views/dashboard/dashboard.dart';

class LayananPage extends StatelessWidget {
  const LayananPage({super.key});

  Future<List<Map<String, String>>> fetchLayananFromDokterProfile() async {
    final snapshot =
        await FirebaseFirestore.instance.collection('dokter_profil').get();

    final Set<String> layananUnik = {};

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final spesialis = data['spesialis'];
      if (spesialis != null &&
          spesialis is String &&
          spesialis.trim().isNotEmpty) {
        layananUnik.add(spesialis.trim());
      }
    }

    return layananUnik
        .map((layanan) => {"nama": layanan, "status": "Aktif"})
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar header
                Container(
                  width: double.infinity,
                  height: 150,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/layanan.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Judul "Layanan Klinik"
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Layanan Klinik',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // FutureBuilder untuk layanan dari Firestore
                FutureBuilder<List<Map<String, String>>>(
                  future: fetchLayananFromDokterProfile(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }

                    if (snapshot.hasError) {
                      return Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text("Terjadi kesalahan: ${snapshot.error}"),
                      );
                    }

                    final layananList = snapshot.data ?? [];

                    if (layananList.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text("Belum ada layanan tersedia."),
                      );
                    }

                    return ListView.builder(
                      itemCount: layananList.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final layanan = layananList[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ListTile(
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.blue[100],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.local_hospital,
                                color: Colors.blue,
                                size: 32,
                              ),
                            ),
                            title: Text(
                              layanan['nama']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              layanan['status']!,
                              style: const TextStyle(color: Colors.blue),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),

                const SizedBox(height: 32),
              ],
            ),
          ),

          // Tombol kembali (<) tetap di atas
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
}
