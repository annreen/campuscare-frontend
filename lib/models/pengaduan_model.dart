import 'simple_user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PengaduanModel {
  final String id;
  final String userId;
  final SimpleUserModel? user;
  final String judul;
  final String kategori;
  final String lokasi;
  final String deskripsi;
  final String? foto;
  final String? fotoUrl;
  final String status;
  final Timestamp? createdAt;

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
      id: json["id"] ?? "",
      userId: json["user_id"] ?? "",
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
      createdAt: json["created_at"],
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
