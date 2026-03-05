import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:apps_pedicare/models/pasien_model.dart';

class PasienService {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  Future<void> simpanDataPasien(PasienModel pasien) async {
    final uid = _auth.currentUser!.uid;

    // Referensi koleksi pasien
    final pasienCollection = _firestore.collection('pasien');

    // Ambil lastIdPasien dari koleksi config (atau metadata)
    final configRef = _firestore.collection('config').doc('counter');
    final configSnap = await configRef.get();

    int lastId = 0;
    if (configSnap.exists && configSnap.data()!.containsKey('lastIdPasien')) {
      lastId = configSnap['lastIdPasien'];
    }

    // Buat IDPasien baru
    final newIdNumber = lastId + 1;
    final idPasien = '2025.${newIdNumber.toString().padLeft(4, '0')}';

    // Buat data model baru dengan IDPasien
    final newPasien = PasienModel(
      idPasien: idPasien,
      nama: pasien.nama,
      nik: pasien.nik,
      hp: pasien.hp,
      ttl: pasien.ttl,
      alamat: pasien.alamat,
      kelamin: pasien.kelamin,
      email: pasien.email,
      uid: uid,
    );

    // Simpan ke Firestore dengan UID sebagai dokumen
    await pasienCollection.doc(uid).set(newPasien.toMap());

    // Update lastIdPasien di config
    await configRef.set({'lastIdPasien': newIdNumber}, SetOptions(merge: true));
  }

  // Cek apakah data pasien sudah diisi berdasarkan UID
  Future<bool> isPasienDataExist() async {
    final uid = _auth.currentUser!.uid;
    final doc = await _firestore.collection('pasien').doc(uid).get();
    return doc.exists;
  }
}
