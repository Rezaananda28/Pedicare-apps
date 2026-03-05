import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:apps_pedicare/models/dokter_model.dart';
import 'package:apps_pedicare/views/dokter/profile/edit_profile_dokter.dart';
import 'package:apps_pedicare/views/dokter/profile/change_password_dokter.dart';

class ProfileDokter extends StatefulWidget {
  final String idDokter;

  const ProfileDokter({super.key, required this.idDokter});

  @override
  State<ProfileDokter> createState() => _ProfileDokterState();
}

class _ProfileDokterState extends State<ProfileDokter> {
  DokterModel? dokter;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchDokterData();
  }

  Future<void> fetchDokterData() async {
    try {
      final doc =
          await FirebaseFirestore.instance
              .collection('dokter_profil')
              .doc(widget.idDokter)
              .get();

      if (doc.exists) {
        setState(() {
          dokter = DokterModel.fromFirestore(doc.id, doc.data()!);
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      print('Error fetching profile: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F1E9),
      body:
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : dokter == null
              ? const Center(child: Text('Data dokter tidak ditemukan'))
              : SingleChildScrollView(
                child: Column(
                  children: [
                    // Header
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.only(top: 60, bottom: 30),
                      decoration: const BoxDecoration(
                        color: Color(0xFF2F725D),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30),
                        ),
                      ),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundColor: Colors.grey.shade300,
                            backgroundImage:
                                dokter!.foto.isNotEmpty
                                    ? (dokter!.foto.startsWith('http')
                                        ? NetworkImage(dokter!.foto)
                                        : MemoryImage(
                                              base64Decode(dokter!.foto),
                                            )
                                            as ImageProvider)
                                    : AssetImage(
                                      'assets/images/profile_default.png',
                                    ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            dokter!.nama,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Card Info
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          buildInfoTile(Icons.badge, 'ID Dokter', dokter!.id),
                          const Divider(),
                          buildInfoTile(Icons.email, 'Email', dokter!.email),
                          const Divider(),
                          buildInfoTile(
                            Icons.medical_services,
                            'Spesialis',
                            dokter!.spesialis,
                          ),
                          const Divider(),
                          buildInfoTile(Icons.phone_android, 'Hp', dokter!.hp),
                          const Divider(),
                          buildInfoTile(
                            Icons.transgender,
                            'Kelamin',
                            dokter!.kelamin,
                          ),
                          const Divider(),
                          buildInfoTile(
                            Icons.location_on,
                            'Alamat',
                            dokter!.alamat,
                          ),
                          const Divider(),

                          // Tombol Aksi
                          buildActionTile(Icons.edit, 'Edit Profile', () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (_) => EditProfile(dokterId: dokter!.id),
                              ),
                            );
                          }),
                          const Divider(),
                          buildActionTile(Icons.lock, 'Change Password', () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (_) => ChangePassword(idDokter: dokter!.id),
                              ),
                            );
                          }),
                          const Divider(),
                          buildActionTile(
                            Icons.logout,
                            'Log Out',
                            () {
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
                                              () => Navigator.pop(context),
                                        ),
                                        TextButton(
                                          child: const Text("Keluar"),
                                          onPressed: () {
                                            Navigator.pop(context);
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ],
                                    ),
                              );
                            },
                            iconColor: Colors.red,
                            textColor: Colors.red,
                            arrowColor: Colors.red,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
    );
  }

  Widget buildInfoTile(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.teal),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              Text(
                value,
                style: const TextStyle(fontSize: 14, color: Colors.teal),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildActionTile(
    IconData icon,
    String title,
    VoidCallback onTap, {
    Color iconColor = Colors.teal,
    Color textColor = Colors.black,
    Color arrowColor = Colors.grey,
  }) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: iconColor),
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w500, color: textColor),
      ),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: arrowColor),
      onTap: onTap,
    );
  }
}
