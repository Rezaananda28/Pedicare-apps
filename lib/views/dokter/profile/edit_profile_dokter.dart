import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

class EditProfile extends StatefulWidget {
  final String dokterId;
  const EditProfile({super.key, required this.dokterId});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _spesialisController = TextEditingController();
  final _hpController = TextEditingController();
  final _alamatController = TextEditingController();

  String _kelamin = 'Perempuan';
  String? _base64Foto;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    try {
      final doc =
          await FirebaseFirestore.instance
              .collection('dokter_profil')
              .doc(widget.dokterId)
              .get();

      if (doc.exists) {
        final data = doc.data()!;
        _namaController.text = data['nama'] ?? '';
        _emailController.text = data['email'] ?? '';
        _spesialisController.text = data['spesialis'] ?? '';
        _hpController.text = data['hp'] ?? '';
        _alamatController.text = data['alamat'] ?? '';
        _kelamin = data['kelamin'] ?? 'Perempuan';
        _base64Foto = data['foto'];
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal memuat data: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _pickAndSaveBase64Image() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile == null) return;

      // Compress the image
      final compressedBytes = await FlutterImageCompress.compressWithFile(
        pickedFile.path,
        minWidth: 480,
        minHeight: 480,
        quality: 60,
      );

      if (compressedBytes == null) throw Exception('Gagal mengompres gambar');

      final base64Image = base64Encode(compressedBytes);

      await FirebaseFirestore.instance
          .collection('dokter_profil')
          .doc(widget.dokterId)
          .update({'foto': base64Image});

      setState(() {
        _base64Foto = base64Image;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Foto berhasil diperbarui')));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal upload foto: $e')));
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      await FirebaseFirestore.instance
          .collection('dokter_profil')
          .doc(widget.dokterId)
          .update({
            'nama': _namaController.text,
            'email': _emailController.text,
            'spesialis': _spesialisController.text,
            'hp': _hpController.text,
            'kelamin': _kelamin,
            'alamat': _alamatController.text,
            'foto': _base64Foto ?? '',
          });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profil berhasil diperbarui'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menyimpan: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  InputDecoration _inputDecoration(String label) => InputDecoration(
    labelText: label,
    filled: true,
    fillColor: Colors.white,
    floatingLabelBehavior: FloatingLabelBehavior.always,
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFF2F725D), width: 2),
    ),
  );

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFFF5F9F7),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F9F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2F725D),
        title: const Text(
          'Edit Profile',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 30),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  CircleAvatar(
                    radius: 70,
                    backgroundColor: Colors.grey.shade300,
                    backgroundImage:
                        _base64Foto != null && _base64Foto!.isNotEmpty
                            ? (_base64Foto!.startsWith('http')
                                ? NetworkImage(_base64Foto!) as ImageProvider
                                : MemoryImage(base64Decode(_base64Foto!)))
                            : null,
                    child:
                        _base64Foto == null || _base64Foto!.isEmpty
                            ? const Icon(
                              Icons.person,
                              size: 70,
                              color: Colors.white,
                            )
                            : null,
                  ),
                  Positioned(
                    bottom: 4,
                    right: 10,
                    child: GestureDetector(
                      onTap: _pickAndSaveBase64Image,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          border: Border.all(
                            color: const Color(0xFF2F725D),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.edit,
                          size: 24,
                          color: Color(0xFF2F725D),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 36),
              TextFormField(
                controller: _namaController,
                decoration: _inputDecoration('Nama Lengkap'),
                validator:
                    (value) =>
                        value == null || value.isEmpty
                            ? 'Nama tidak boleh kosong'
                            : null,
              ),
              const SizedBox(height: 22),
              TextFormField(
                controller: _emailController,
                decoration: _inputDecoration('Email'),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty)
                    return 'Email tidak boleh kosong';
                  final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                  return !emailRegex.hasMatch(value)
                      ? 'Format email tidak valid'
                      : null;
                },
              ),
              const SizedBox(height: 22),
              TextFormField(
                controller: _spesialisController,
                decoration: _inputDecoration('Spesialisasi'),
                validator:
                    (value) =>
                        value == null || value.isEmpty
                            ? 'Spesialisasi tidak boleh kosong'
                            : null,
              ),
              const SizedBox(height: 22),
              TextFormField(
                controller: _hpController,
                decoration: _inputDecoration('Nomor HP'),
                keyboardType: TextInputType.phone,
                validator:
                    (value) =>
                        value == null || value.isEmpty
                            ? 'Nomor HP tidak boleh kosong'
                            : null,
              ),
              const SizedBox(height: 22),
              TextFormField(
                initialValue: _kelamin,
                readOnly: true,
                decoration: _inputDecoration('Jenis Kelamin'),
              ),
              const SizedBox(height: 22),
              TextFormField(
                controller: _alamatController,
                maxLines: 4,
                decoration: _inputDecoration('Alamat'),
                validator:
                    (value) =>
                        value == null || value.isEmpty
                            ? 'Alamat tidak boleh kosong'
                            : null,
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _saveProfile,
                  style: ElevatedButton.styleFrom(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    backgroundColor: const Color(0xFF2F725D),
                  ),
                  child: const Text(
                    'SIMPAN',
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
      ),
    );
  }
}
