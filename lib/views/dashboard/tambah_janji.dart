import 'package:apps_pedicare/models/dokter_model.dart';
import 'package:apps_pedicare/models/janji_model.dart';
import 'package:apps_pedicare/services/dokter_service.dart';
import 'package:apps_pedicare/services/janji_service.dart';
import 'package:apps_pedicare/views/dashboard/janji_sukses.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TambahJanjiPage extends StatefulWidget {
  const TambahJanjiPage({super.key});

  @override
  State<TambahJanjiPage> createState() => _TambahJanjiPageState();
}

class _TambahJanjiPageState extends State<TambahJanjiPage> {
  String? selectedDokter;
  String? selectedLayanan;
  DateTime? selectedTanggal;
  TimeOfDay? selectedWaktu;

  TextEditingController waktuController = TextEditingController();
  TextEditingController tanggalController = TextEditingController();
  TextEditingController keluhanController = TextEditingController();

  List<DokterModel> dokterList = [];

  @override
  void initState() {
    super.initState();
    fetchDokterFromFirestore();
  }

  Future<void> fetchDokterFromFirestore() async {
    final list = await DokterService().getAllDokter();
    setState(() {
      dokterList = list;
    });
  }

  List<String> get layananList =>
      dokterList.map((e) => e.spesialis).toSet().toList();

  List<String> get dokterBySelectedLayanan =>
      dokterList
          .where((e) => e.spesialis == selectedLayanan)
          .map((e) => e.nama)
          .toList();

  @override
  void dispose() {
    waktuController.dispose();
    tanggalController.dispose();
    keluhanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: 150,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/profile_banner.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Buat Janji',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 30),

                    _buildDropdown(
                      'Pilih Layanan',
                      Icons.medical_services_outlined,
                      selectedLayanan,
                      (value) {
                        setState(() {
                          selectedLayanan = value;
                          selectedDokter = null;
                        });
                      },
                      items:
                          layananList
                              .map(
                                (layanan) => DropdownMenuItem(
                                  value: layanan,
                                  child: Text(layanan),
                                ),
                              )
                              .toList(),
                      enabled: true,
                    ),

                    const SizedBox(height: 20),

                    _buildDropdown(
                      'Pilih Dokter',
                      Icons.person,
                      selectedDokter,
                      (value) {
                        setState(() {
                          selectedDokter = value;
                        });
                      },
                      items:
                          selectedLayanan == null
                              ? [
                                const DropdownMenuItem<String>(
                                  value: null,
                                  child: Text(
                                    'Pilih layanan terlebih dahulu',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ),
                              ]
                              : dokterBySelectedLayanan
                                  .map(
                                    (dokter) => DropdownMenuItem<String>(
                                      value: dokter,
                                      child: Text(dokter),
                                    ),
                                  )
                                  .toList(),
                      enabled: selectedLayanan != null,
                    ),

                    const SizedBox(height: 20),
                    _buildKeluhanField(),
                    const SizedBox(height: 20),
                    _buildDateField(),
                    const SizedBox(height: 20),
                    _buildTimeField(),
                    const SizedBox(height: 30),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (selectedLayanan == null ||
                              selectedDokter == null ||
                              selectedTanggal == null ||
                              selectedWaktu == null ||
                              keluhanController.text.isEmpty) {
                            _showSnackbar("Semua data harus diisi!");
                            return;
                          }

                          final user = FirebaseAuth.instance.currentUser;
                          if (user == null) return;

                          final doc =
                              await FirebaseFirestore.instance
                                  .collection('pasien')
                                  .doc(user.uid)
                                  .get();

                          if (!doc.exists) {
                            _showSnackbar("Data pasien tidak ditemukan");
                            return;
                          }

                          final pasienData = doc.data() ?? {};

                          final selectedDokterModel = dokterList.firstWhere(
                            (dokter) => dokter.nama == selectedDokter,
                            orElse:
                                () =>
                                    throw Exception(
                                      'ID Dokter tidak ditemukan',
                                    ),
                          );

                          final janji = JanjiModel(
                            layanan: selectedLayanan!,
                            dokter: selectedDokter!,
                            tanggal: DateFormat(
                              'yyyy-MM-dd',
                            ).format(selectedTanggal!),
                            waktu: waktuController.text,
                            keluhan: keluhanController.text,
                            status: 'menunggu',
                            createdAt: Timestamp.now(),
                            pasienId: user.uid,
                            idPasien: pasienData['idPasien'] ?? '-',
                            pasienNama: pasienData['nama'] ?? '-',
                            pasienHp: pasienData['hp'] ?? '-',
                            idDokter:
                                selectedDokterModel.id, // ✅ tambahan penting
                          );

                          await JanjiService().tambahJanji(janji);

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SuksesJanji(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.lightBlueAccent,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'BUAT JANJI',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(
    String hint,
    IconData icon,
    String? selectedValue,
    Function(String?) onChanged, {
    required List<DropdownMenuItem<String>> items,
    bool enabled = true,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: enabled ? Colors.grey[200] : Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[600]),
          const SizedBox(width: 10),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value:
                    items.any((item) => item.value == selectedValue)
                        ? selectedValue
                        : null,
                hint: Text(hint, style: const TextStyle(color: Colors.grey)),
                items: items,
                onChanged: enabled ? onChanged : null,
                isExpanded: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeluhanField() {
    return TextField(
      controller: keluhanController,
      maxLines: 3,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.message, color: Colors.grey),
        hintText: 'Keluhan',
        filled: true,
        fillColor: Colors.grey[200],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
      ),
    );
  }

  Widget _buildDateField() {
    return TextField(
      controller: tanggalController,
      readOnly: true,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.calendar_today, color: Colors.grey),
        hintText: 'Tanggal Appointment',
        filled: true,
        fillColor: Colors.grey[200],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
      ),
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: selectedTanggal ?? DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime(2100),
        );
        if (date != null) {
          setState(() {
            selectedTanggal = date;
            tanggalController.text = DateFormat('dd/MM/yyyy').format(date);
          });
        }
      },
    );
  }

  Widget _buildTimeField() {
    final isEnabled = selectedTanggal != null;
    return TextField(
      controller: waktuController,
      readOnly: true,
      enabled: isEnabled,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.access_time, color: Colors.grey),
        hintText: 'Pilih Waktu',
        filled: true,
        fillColor: Colors.grey[200],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
      ),
      onTap: () async {
        if (!isEnabled) {
          _showSnackbar("Pilih tanggal terlebih dahulu");
          return;
        }

        final pickedTime = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.now(),
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(alwaysUse24HourFormat: true),
              child: child!,
            );
          },
        );

        if (pickedTime != null) {
          if (pickedTime.hour < 8 || pickedTime.hour > 20) {
            _showSnackbar("Jam hanya diperbolehkan antara 08:00 - 20:00");
            return;
          }

          setState(() {
            selectedWaktu = pickedTime;
            waktuController.text = formatTimeOfDay24(pickedTime);
          });
        }
      },
    );
  }

  String formatTimeOfDay24(TimeOfDay tod) {
    final hours = tod.hour.toString().padLeft(2, '0');
    final minutes = tod.minute.toString().padLeft(2, '0');
    return '$hours:$minutes';
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
