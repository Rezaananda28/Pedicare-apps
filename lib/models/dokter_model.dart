class DokterModel {
  final String id;
  final String nama;
  final String email;
  final String hp;
  final String spesialis;
  final String kelamin;
  final String alamat;
  final String foto; 
  final Map<String, dynamic> jadwal;

  DokterModel({
    required this.id,
    required this.nama,
    required this.email,
    required this.hp,
    required this.spesialis,
    required this.kelamin,
    required this.alamat,
    required this.foto, 
    required this.jadwal,
  });

  factory DokterModel.fromFirestore(String id, Map<String, dynamic> data) {
    return DokterModel(
      id: id,
      nama: data['nama'] ?? '',
      email: data['email'] ?? '',
      hp: data['hp'] ?? '',
      spesialis: data['spesialis'] ?? '',
      kelamin: data['kelamin'] ?? '',
      alamat: data['alamat'] ?? '',
      foto: data['foto'] ?? '', 
      jadwal: Map<String, dynamic>.from(data['jadwal'] ?? {}),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nama': nama,
      'email': email,
      'hp': hp,
      'spesialis': spesialis,
      'kelamin': kelamin,
      'alamat': alamat,
      'foto': foto, 
      'jadwal': jadwal,
    };
  }

  static DokterModel? fromMap(Map<String, dynamic> map) {
    if (map.isEmpty) return null;
    return DokterModel(
      id: map['id'] ?? '',
      nama: map['nama'] ?? '',
      email: map['email'] ?? '',
      hp: map['hp'] ?? '',
      spesialis: map['spesialis'] ?? '',
      kelamin: map['kelamin'] ?? '',
      alamat: map['alamat'] ?? '',
      foto: map['foto'] ?? '', 
      jadwal: Map<String, dynamic>.from(map['jadwal'] ?? {}),
    );
  }
}
