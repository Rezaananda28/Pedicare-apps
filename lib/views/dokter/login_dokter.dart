import 'package:flutter/material.dart';
import 'package:apps_pedicare/services/dokter_service.dart';
import 'package:apps_pedicare/views/dokter/dashboard_dokter.dart';
import 'package:apps_pedicare/views/login/background.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LoginPageDokter extends StatefulWidget {
  @override
  _LoginPageDokterState createState() => _LoginPageDokterState();
}

class _LoginPageDokterState extends State<LoginPageDokter> {
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final DokterService _dokterService = DokterService();

  bool _isLoading = false;
  String? _errorMsg;

  void _handleLogin() async {
    final id = _idController.text.trim();
    final password = _passwordController.text.trim();

    if (id.isEmpty || password.isEmpty) {
      setState(() => _errorMsg = 'ID dan Password wajib diisi');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMsg = null;
    });

    // Ganti dengan pemanggilan login yang mengembalikan bool
    final isLoginSuccess = await _dokterService.validateLogin(id, password);

    setState(() => _isLoading = false);

    if (isLoginSuccess) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => DashboardDokter(idDokter: id)),
      );
    } else {
      setState(() => _errorMsg = 'Login gagal. ID atau password salah.');
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: Background(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: size.height * 0.15),
              Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: const Text(
                  "LOGIN DOKTER",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 86, 179, 255),
                    fontSize: 32,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 40),
                child: TextField(
                  controller: _idController,
                  decoration: const InputDecoration(labelText: "ID Dokter"),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 40),
                child: TextField(
                  controller: _passwordController,
                  decoration: const InputDecoration(labelText: "Password"),
                  obscureText: true,
                ),
              ),
              if (_errorMsg != null)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    _errorMsg!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              const SizedBox(height: 30),
              _isLoading
                  ? const CircularProgressIndicator()
                  : Container(
                    alignment: Alignment.centerRight,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 10,
                    ),
                    child: ElevatedButton(
                      onPressed: _handleLogin,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(80.0),
                        ),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        height: 50.0,
                        width: size.width * 0.5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(80.0),
                          gradient: const LinearGradient(
                            colors: [
                              Color.fromARGB(255, 86, 179, 255),
                              Color.fromARGB(255, 26, 112, 182),
                            ],
                          ),
                        ),
                        child: const Text(
                          "LOGIN",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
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
