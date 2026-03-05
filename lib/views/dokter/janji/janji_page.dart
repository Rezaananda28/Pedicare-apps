import 'package:flutter/material.dart';
import 'package:apps_pedicare/views/dokter/janji/janji_hari_ini.dart';
import 'package:apps_pedicare/views/dokter/janji/semua_janji.dart';

class HaloJanji extends StatelessWidget {
  final String idDokter;

  const HaloJanji({super.key, required this.idDokter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        children: [
          SafeArea(
            child: Container(
              width: double.infinity,
              height: 56,
              color: Colors.teal,
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.local_hospital, color: Colors.white, size: 24),
                  SizedBox(width: 8),
                  Text(
                    'PEDICARE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Janji',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Janji Hari Ini
                    Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.calendar_today,
                          color: Colors.teal,
                        ),
                        title: const Text(
                          'Janji Hari Ini',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: const Text('Lihat detail'),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => JanjiHariIni(idDokter: idDokter),
                            ),
                          );
                        },
                      ),
                    ),

                    // Semua Janji
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.list_alt, color: Colors.teal),
                        title: const Text(
                          'Semua Janji',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: const Text('Lihat detail'),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => SemuaJanji(idDokter: idDokter),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
