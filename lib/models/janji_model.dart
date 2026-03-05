import 'package:cloud_firestore/cloud_firestore.dart';

class JanjiModel {
  final String? id;
  final String layanan;
  final String dokter;
  final String tanggal;
  final String waktu;
  final String keluhan;
  final String status;
  final Timestamp createdAt;

  final String pasienId;
  final String pasienNama;
  final String pasienHp;
  final String idPasien;
  final String idDokter; // ✅ pastikan ini ditambahkan kalau digunakan

  JanjiModel({
    this.id,
    required this.layanan,
    required this.dokter,
    required this.tanggal,
    required this.waktu,
    required this.keluhan,
    required this.status,
    required this.createdAt,
    required this.pasienId,
    required this.pasienNama,
    required this.pasienHp,
    required this.idPasien,
    required this.idDokter, // ✅ juga di sini
  });

  Map<String, dynamic> toMap() {
    return {
      'layanan': layanan,
      'dokter': dokter,
      'tanggal': tanggal,
      'waktu': waktu,
      'keluhan': keluhan,
      'status': status,
      'createdAt': createdAt,
      'pasienId': pasienId,
      'pasienNama': pasienNama,
      'pasienHp': pasienHp,
      'idPasien': idPasien,
      'idDokter': idDokter,
    };
  }

  factory JanjiModel.fromMap(Map<String, dynamic> map, {String? id}) {
    return JanjiModel(
      id: id,
      layanan: map['layanan'] ?? '',
      dokter: map['dokter'] ?? '',
      tanggal: map['tanggal'] ?? '',
      waktu: map['waktu'] ?? '',
      keluhan: map['keluhan'] ?? '',
      status: map['status'] ?? '',
      createdAt: map['createdAt'] ?? Timestamp.now(),
      pasienId: map['pasienId'] ?? '',
      pasienNama: map['pasienNama'] ?? '',
      pasienHp: map['pasienHp'] ?? '',
      idPasien: map['idPasien'] ?? '',
      idDokter: map['idDokter'] ?? '',
    );
  }
}
