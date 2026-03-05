import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:apps_pedicare/models/dokter_model.dart';

class DokterService {
  final CollectionReference _loginCollection = FirebaseFirestore.instance
      .collection('dokter_login');

  final CollectionReference _profilCollection = FirebaseFirestore.instance
      .collection('dokter_profil'); // ✅ ambil data lengkap dari sini

  // Fungsi login dokter
  Future<bool> validateLogin(String id, String password) async {
    try {
      final doc = await _loginCollection.doc(id).get(); // 🛡 untuk login
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        return data['password'] == password;
      }
    } catch (e) {
      // Optional logging
    }
    return false;
  }

  // Fungsi mengambil semua dokter untuk dropdown di Buat Janji
  Future<List<DokterModel>> getAllDokter() async {
    try {
      final snapshot = await _profilCollection.get(); // ✅ ambil dari profil
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return DokterModel.fromFirestore(doc.id, data);
      }).toList();
    } catch (e) {
      return []; // Jika error, kembalikan list kosong
    }
  }
}
