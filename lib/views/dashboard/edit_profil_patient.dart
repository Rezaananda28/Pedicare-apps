import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EditProfilPagePatient extends StatefulWidget {
  const EditProfilPagePatient({super.key});

  @override
  State<EditProfilPagePatient> createState() => _EditProfilPagePatientState();
}

class _EditProfilPagePatientState extends State<EditProfilPagePatient> {
  final _formKey = GlobalKey<FormState>();

  final _namaController = TextEditingController();
  final _nikController = TextEditingController();
  final _emailController = TextEditingController();
  final _hpController = TextEditingController();
  final _ttlController = TextEditingController();
  final _alamatController = TextEditingController();
  String? _kelamin;

  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final uid = _auth.currentUser?.uid;
    if (uid != null) {
      final doc = await _firestore.collection('pasien').doc(uid).get();
      if (doc.exists) {
        final data = doc.data()!;
        setState(() {
          _namaController.text = data['nama'] ?? '';
          _nikController.text = data['nik'] ?? '';
          _emailController.text = data['email'] ?? '';
          _hpController.text = data['hp'] ?? '';
          _ttlController.text = data['ttl'] ?? '';
          _alamatController.text = data['alamat'] ?? '';
          _kelamin = data['kelamin'] ?? null;
        });
      }
    }
  }

  Future<void> _simpanPerubahan() async {
    if (_formKey.currentState!.validate()) {
      final uid = _auth.currentUser?.uid;
      if (uid != null) {
        try {
          await _firestore.collection('pasien').doc(uid).update({
            'nama': _namaController.text.trim(),
            'nik': _nikController.text.trim(),
            'email': _emailController.text.trim(),
            'hp': _hpController.text.trim(),
            'ttl': _ttlController.text.trim(),
            'alamat': _alamatController.text.trim(),
            'kelamin': _kelamin,
          });

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text("Profil berhasil diperbarui!"),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              duration: const Duration(seconds: 3),
            ),
          );

          Navigator.pop(context);
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Gagal menyimpan perubahan: $e"),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  Widget buildInputField({
    required String label,
    required TextEditingController controller,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator:
            (value) => value!.isEmpty ? '$label tidak boleh kosong' : null,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: icon != null ? Icon(icon, color: Colors.blueGrey) : null,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget buildDropdownField() {
    return DropdownButtonFormField<String>(
      value: _kelamin,
      decoration: InputDecoration(
        labelText: "Jenis Kelamin",
        prefixIcon: const Icon(Icons.wc, color: Colors.blueGrey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items:
          ['Laki-laki', 'Perempuan']
              .map(
                (gender) =>
                    DropdownMenuItem(value: gender, child: Text(gender)),
              )
              .toList(),
      onChanged: (val) => setState(() => _kelamin = val),
      validator: (val) => val == null ? 'Pilih jenis kelamin' : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profil"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              buildInputField(
                label: "Nama Lengkap",
                controller: _namaController,
                icon: Icons.person,
              ),
              buildInputField(
                label: "NIK / Nomor KK",
                controller: _nikController,
                icon: Icons.credit_card,
                keyboardType: TextInputType.number,
              ),
              buildInputField(
                label: "Email",
                controller: _emailController,
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
              ),
              buildInputField(
                label: "Nomor HP",
                controller: _hpController,
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
              ),
              buildDropdownField(),
              const SizedBox(height: 16),
              buildInputField(
                label: "Tempat, Tanggal Lahir",
                controller: _ttlController,
                icon: Icons.cake,
              ),
              buildInputField(
                label: "Alamat Lengkap",
                controller: _alamatController,
                icon: Icons.location_on,
                maxLines: 3,
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _simpanPerubahan,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "SIMPAN",
                    style: TextStyle(
                      fontSize: 16,
                      letterSpacing: 1,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
