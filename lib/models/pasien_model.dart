class PasienModel {
  final String idPasien;
  final String nama;
  final String nik;
  final String hp;
  final String ttl;
  final String alamat;
  final String kelamin;
  final String email;
  final String uid;

  PasienModel({
    required this.idPasien,
    required this.nama,
    required this.nik,
    required this.hp,
    required this.ttl,
    required this.alamat,
    required this.kelamin,
    required this.email,
    required this.uid,
  });

  Map<String, dynamic> toMap() {
    return {
      'idPasien': idPasien,
      'nama': nama,
      'nik': nik,
      'hp': hp,
      'ttl': ttl,
      'alamat': alamat,
      'kelamin': kelamin,
      'email': email,
      'uid': uid,
    };
  }

  factory PasienModel.fromMap(Map<String, dynamic> map) {
    return PasienModel(
      idPasien: map['idPasien'] ?? '',
      nama: map['nama'] ?? '',
      nik: map['nik'] ?? '',
      hp: map['hp'] ?? '',
      ttl: map['ttl'] ?? '',
      alamat: map['alamat'] ?? '',
      kelamin: map['kelamin'] ?? '',
      email: map['email'] ?? '',
      uid: map['uid'] ?? '',
    );
  }
}
