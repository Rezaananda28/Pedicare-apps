import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:apps_pedicare/views/dokter/profile/profile_dokter_page.dart';
import 'package:apps_pedicare/views/dokter/dashboard_dokter.dart';

class ChangePassword extends StatefulWidget {
  final String idDokter;

  const ChangePassword({super.key, required this.idDokter});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final _formKey = GlobalKey<FormState>();
  final _currentPass = TextEditingController();
  final _newPass = TextEditingController();
  final _confirmPass = TextEditingController();

  bool _currentPassVisible = false;
  bool _newPassVisible = false;
  bool _confirmPassVisible = false;

  String? currentPasswordInDb;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchCurrentPassword();
  }

  Future<void> fetchCurrentPassword() async {
    try {
      final doc =
          await FirebaseFirestore.instance
              .collection('dokter_login') // ← PERBAIKAN DI SINI
              .doc(widget.idDokter)
              .get();

      if (doc.exists) {
        setState(() {
          currentPasswordInDb = doc['password'];
          isLoading = false;
        });
        print("Password dari DB: ${currentPasswordInDb}");
      } else {
        setState(() {
          isLoading = false;
        });
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Akun tidak ditemukan.')));
      }
    } catch (e) {
      print('Error fetching password: $e');
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal mengambil data: $e')));
    }
  }

  void _handleSubmit() async {
    if (_formKey.currentState!.validate()) {
      if (_currentPass.text.trim() != currentPasswordInDb?.trim()) {
        print("Input: ${_currentPass.text.trim()}");
        print("DB: ${currentPasswordInDb?.trim()}");
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Password lama salah')));
        return;
      }

      try {
        await FirebaseFirestore.instance
            .collection(
              'dokter_login',
            ) // ← UPDATE PASSWORD DI KOLEKSI YANG BENAR
            .doc(widget.idDokter)
            .update({'password': _newPass.text});

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => PasswordResetSuccess(idDokter: widget.idDokter),
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error updating password: $e')));
      }
    }
  }

  Widget _buildPasswordField(
    String label,
    TextEditingController controller, {
    bool confirm = false,
    required bool isVisible,
    required VoidCallback toggleVisibility,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: controller,
        obscureText: !isVisible,
        validator: (value) {
          if (value == null || value.isEmpty) return 'Field tidak boleh kosong';
          if (confirm && value != _newPass.text) {
            return 'Password tidak sama';
          }
          return null;
        },
        decoration: InputDecoration(
          labelText: label,
          border: const UnderlineInputBorder(),
          suffixIcon: IconButton(
            icon: Icon(
              isVisible ? Icons.visibility : Icons.visibility_off,
              color: Colors.grey,
            ),
            onPressed: toggleVisibility,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reset Password'),
        leading: const BackButton(),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body:
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _buildPasswordField(
                        'Password Lama',
                        _currentPass,
                        isVisible: _currentPassVisible,
                        toggleVisibility: () {
                          setState(() {
                            _currentPassVisible = !_currentPassVisible;
                          });
                        },
                      ),
                      _buildPasswordField(
                        'Password Baru',
                        _newPass,
                        isVisible: _newPassVisible,
                        toggleVisibility: () {
                          setState(() {
                            _newPassVisible = !_newPassVisible;
                          });
                        },
                      ),
                      _buildPasswordField(
                        'Konfirmasi Password Baru',
                        _confirmPass,
                        confirm: true,
                        isVisible: _confirmPassVisible,
                        toggleVisibility: () {
                          setState(() {
                            _confirmPassVisible = !_confirmPassVisible;
                          });
                        },
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _handleSubmit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2F725D),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'UPDATE PASSWORD',
                            style: TextStyle(color: Colors.white),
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

class PasswordResetSuccess extends StatelessWidget {
  final String idDokter;

  const PasswordResetSuccess({super.key, required this.idDokter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle_outline,
                size: 100,
                color: Color(0xFF7F56D9),
              ),
              const SizedBox(height: 32),
              const Text(
                'Password Berhasil Diubah',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Password baru kamu sudah tersimpan.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder:
                            (_) => DashboardDokter(
                              idDokter:
                                  idDokter, // Biar langsung ke tab Profile
                            ),
                      ),
                      (route) => false,
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2F725D),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'LANJUTKAN',
                    style: TextStyle(color: Colors.white),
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
