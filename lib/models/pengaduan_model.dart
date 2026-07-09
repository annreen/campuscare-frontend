import 'simple_user_model.dart';

class PengaduanModel {
  final int id;
  final int userId;
  final SimpleUserModel? user;
  final String judul;
  final String kategori;
  final String lokasi;
  final String deskripsi;
  final String? foto;
  final String? fotoUrl;
  final String status;
  final String createdAt;

  PengaduanModel({
    required this.id,
    required this.userId,
    this.user,
    required this.judul,
    required this.kategori,
    required this.lokasi,
    required this.deskripsi,
    this.foto,
    this.fotoUrl,
    required this.status,
    required this.createdAt,
  });

  factory PengaduanModel.fromJson(Map<String, dynamic> json) {
    return PengaduanModel(
      id: json["id"] ?? 0,
      userId: json["user_id"] ?? 0,
      user: json["user"] != null
          ? SimpleUserModel.fromJson(json["user"])
          : null,
      judul: json["judul"] ?? "",
      kategori: json["kategori"] ?? "",
      lokasi: json["lokasi"] ?? "",
      deskripsi: json["deskripsi"] ?? "",
      foto: json["foto"],
      fotoUrl: json["foto_url"],
      status: json["status"] ?? "",
      createdAt: json["created_at"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "user_id": userId,
      "user": user,
      "judul": judul,
      "kategori": kategori,
      "lokasi": lokasi,
      "deskripsi": deskripsi,
      "foto": foto,
      "foto_url": fotoUrl,
      "status": status,
      "created_at": createdAt,
    };
  }
}
