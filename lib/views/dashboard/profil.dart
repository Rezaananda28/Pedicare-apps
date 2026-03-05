import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:apps_pedicare/views/dashboard/edit_profil_patient.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      backgroundColor: Colors.white,
      body:
          uid == null
              ? const Center(child: Text("User tidak ditemukan"))
              : FutureBuilder<DocumentSnapshot>(
                future:
                    FirebaseFirestore.instance
                        .collection('pasien')
                        .doc(uid)
                        .get(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || !snapshot.data!.exists) {
                    return const Center(
                      child: Text("Data pasien tidak ditemukan"),
                    );
                  }

                  final data = snapshot.data!.data() as Map<String, dynamic>;

                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 150,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                'assets/images/profile_banner2.jpg',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 20),
                              const Text(
                                'Profil',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 20),
                              ProfileItem(
                                icon: Icons.person,
                                label: 'Nama',
                                value: data['nama'] ?? '',
                                valueColor: Colors.blue,
                              ),
                              const Divider(color: Colors.grey, height: 30),
                              ProfileItem(
                                icon: Icons.credit_card,
                                label: 'NIK / KK',
                                value: data['nik'] ?? '',
                                valueColor: Colors.blue,
                              ),
                              const Divider(color: Colors.grey, height: 30),
                              ProfileItem(
                                icon: Icons.email,
                                label: 'Email',
                                value: data['email'] ?? '',
                                valueColor: Colors.blue,
                              ),
                              const Divider(color: Colors.grey, height: 30),
                              ProfileItem(
                                icon: Icons.phone,
                                label: 'Nomor HP',
                                value: data['hp'] ?? '',
                                valueColor: Colors.blue,
                              ),
                              const Divider(color: Colors.grey, height: 30),
                              ProfileItem(
                                icon: Icons.male,
                                label: 'Jenis Kelamin',
                                value: data['kelamin'] ?? '',
                                valueColor: Colors.blue,
                              ),
                              const Divider(color: Colors.grey, height: 30),
                              ProfileItem(
                                icon: Icons.cake,
                                label: 'Tempat, Tanggal Lahir',
                                value: data['ttl'] ?? '',
                                valueColor: Colors.blue,
                              ),
                              const Divider(color: Colors.grey, height: 30),
                              ProfileItem(
                                icon: Icons.location_on,
                                label: 'Alamat',
                                value: data['alamat'] ?? '',
                                valueColor: Colors.blue,
                              ),
                              const SizedBox(height: 30),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 40,
                                        vertical: 12,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (context) =>
                                                  const EditProfilPagePatient(),
                                        ),
                                      );
                                    },
                                    child: const Text(
                                      'Edit',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 20),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 40,
                                        vertical: 12,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder:
                                            (_) => AlertDialog(
                                              title: const Text("Konfirmasi"),
                                              content: const Text(
                                                "Apakah Anda yakin ingin keluar?",
                                              ),
                                              actions: [
                                                TextButton(
                                                  child: const Text("Batal"),
                                                  onPressed:
                                                      () => Navigator.pop(
                                                        context,
                                                      ),
                                                ),
                                                TextButton(
                                                  child: const Text("Keluar"),
                                                  onPressed: () async {
                                                    Navigator.pop(
                                                      context,
                                                    ); // Tutup dialog
                                                    await FirebaseAuth.instance
                                                        .signOut();
                                                    Navigator.of(
                                                      context,
                                                    ).pushNamedAndRemoveUntil(
                                                      '/',
                                                      (route) => false,
                                                    );
                                                  },
                                                ),
                                              ],
                                            ),
                                      );
                                    },
                                    child: const Text(
                                      'Log Out',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
    );
  }
}

class ProfileItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color valueColor;

  const ProfileItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blue, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(value, style: TextStyle(fontSize: 18, color: valueColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
