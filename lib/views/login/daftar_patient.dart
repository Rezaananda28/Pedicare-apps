import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:apps_pedicare/views/dashboard/dashboard.dart';
import 'package:apps_pedicare/models/pasien_model.dart';
import 'package:apps_pedicare/services/pasien_service.dart';

class PendaftaranPasienPage extends StatefulWidget {
  @override
  _PendaftaranPasienPageState createState() => _PendaftaranPasienPageState();
}

class _PendaftaranPasienPageState extends State<PendaftaranPasienPage> {
  final _formKey = GlobalKey<FormState>();

  final _namaController = TextEditingController();
  final _nikController = TextEditingController();
  final _hpController = TextEditingController();
  final _ttlController = TextEditingController();
  final _alamatController = TextEditingController();
  String? _kelamin;
  bool _isLoading = false;

  @override
  void dispose() {
    _namaController.dispose();
    _nikController.dispose();
    _hpController.dispose();
    _ttlController.dispose();
    _alamatController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final user = FirebaseAuth.instance.currentUser;
        if (user != null) {
          final pasien = PasienModel(
            idPasien: '',
            nama: _namaController.text.trim(),
            nik: _nikController.text.trim(),
            hp: _hpController.text.trim(),
            ttl: _ttlController.text.trim(),
            alamat: _alamatController.text.trim(),
            kelamin: _kelamin!,
            email: user.email ?? '',
            uid: user.uid,
          );

          await PasienService().simpanDataPasien(pasien);

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Dashboard()),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal menyimpan data pasien: $e")),
        );
      } finally {
        setState(() => _isLoading = false);
      }
    }
  }

  Widget buildInput({
    required String label,
    required TextEditingController controller,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator:
            validator ??
            (value) => value!.isEmpty ? '$label tidak boleh kosong' : null,
        style: TextStyle(color: Colors.black87),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: icon != null ? Icon(icon, color: Colors.blueGrey) : null,
          filled: true,
          fillColor: Colors.white.withOpacity(0.7),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.blue),
          ),
        ),
      ),
    );
  }

  Widget buildDropdown() {
    return DropdownButtonFormField<String>(
      value: _kelamin,
      decoration: InputDecoration(
        labelText: "Jenis Kelamin",
        prefixIcon: Icon(Icons.wc, color: Colors.blueGrey),
        filled: true,
        fillColor: Colors.white.withOpacity(0.7),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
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
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: size.height,
            width: size.width,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/login/background2.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 70),
            child: Column(
              children: [
                Text(
                  "Pendaftaran Pasien",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    shadows: [
                      Shadow(
                        blurRadius: 8,
                        color: Colors.white,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(color: Colors.white30),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            buildInput(
                              label: "Nama Lengkap",
                              controller: _namaController,
                              icon: Icons.person,
                            ),
                            buildInput(
                              label: "NIK / Nomor KK",
                              controller: _nikController,
                              icon: Icons.credit_card,
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'NIK tidak boleh kosong';
                                }
                                if (!RegExp(r'^\d{16}$').hasMatch(value)) {
                                  return 'NIK harus 16 digit angka';
                                }
                                return null;
                              },
                            ),
                            buildInput(
                              label: "Nomor HP",
                              controller: _hpController,
                              icon: Icons.phone,
                              keyboardType: TextInputType.phone,
                            ),
                            buildDropdown(),
                            SizedBox(height: 16),
                            buildInput(
                              label: "Tempat, Tanggal Lahir",
                              controller: _ttlController,
                              icon: Icons.cake,
                            ),
                            buildInput(
                              label: "Alamat Lengkap",
                              controller: _alamatController,
                              icon: Icons.home,
                              maxLines: 3,
                            ),
                            SizedBox(height: 20),
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: _isLoading ? null : _submitForm,
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.all(14),
                                  backgroundColor: Color.fromARGB(
                                    255,
                                    86,
                                    179,
                                    255,
                                  ),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child:
                                    _isLoading
                                        ? CircularProgressIndicator(
                                          color: Colors.white,
                                        )
                                        : Text(
                                          "DAFTAR",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: 1.1,
                                          ),
                                        ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
