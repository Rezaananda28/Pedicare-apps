import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:apps_pedicare/models/janji_model.dart';

class JanjiService {
  final CollectionReference _janjiCollection =
      FirebaseFirestore.instance.collection('janji');

  // Tambah janji ke Firestore
  Future<void> tambahJanji(JanjiModel janji) async {
    await _janjiCollection.add(janji.toMap());
  }

  // Ambil semua janji berdasarkan ID Pasien (UID Firebase)
  Future<List<JanjiModel>> getJanjiByPasien(String pasienId) async {
    final snapshot = await _janjiCollection
        .where('pasienId', isEqualTo: pasienId)
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => JanjiModel.fromMap(doc.data() as Map<String, dynamic>, id: doc.id))
        .toList();
  }

  // Ambil semua janji (opsional, bisa untuk admin)
  Future<List<JanjiModel>> getAllJanji() async {
    final snapshot =
        await _janjiCollection.orderBy('createdAt', descending: true).get();

    return snapshot.docs
        .map((doc) => JanjiModel.fromMap(doc.data() as Map<String, dynamic>, id: doc.id))
        .toList();
  }

  // Hapus janji (misalnya untuk pembatalan)
  Future<void> hapusJanji(String id) async {
    await _janjiCollection.doc(id).delete();
  }
}
