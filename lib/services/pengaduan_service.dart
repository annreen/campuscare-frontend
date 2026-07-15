import 'dart:typed_data';
import 'dart:async';
import '../models/pengaduan_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'cloudinary_service.dart';

class PengaduanService {
  final CloudinaryService cloudinaryService = CloudinaryService();

  // ==========================
  // Semua Pengaduan
  // ==========================
  Future<List<PengaduanModel>> getPengaduan() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final snapshot = await FirebaseFirestore.instance
        .collection("pengaduan")
        .where("user_id", isEqualTo: uid)
        .orderBy("created_at", descending: true)
        .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();

      return PengaduanModel.fromJson({"id": doc.id, ...data});
    }).toList();
  }

  // ==========================
  // Detail Pengaduan
  // ==========================
  Future<PengaduanModel> detail(String id) async {
    final doc = await FirebaseFirestore.instance
        .collection("pengaduan")
        .doc(id)
        .get();

    return PengaduanModel.fromJson({"id": doc.id, ...doc.data()!});
  }

  // ==========================
  // Tambah Pengaduan
  // ==========================
  Future<bool> tambah({
    required String judul,
    required String kategori,
    required String lokasi,
    required String deskripsi,
    Uint8List? image,
    String? fileName,
  }) async {
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      String? fotoUrl;

      if (image != null) {
        fotoUrl = await cloudinaryService.uploadImage(
          imageBytes: image,
          fileName: fileName ?? "pengaduan.jpg",
        );
      }
      final doc = await FirebaseFirestore.instance.collection("pengaduan").add({
        "user_id": uid,
        "judul": judul,
        "kategori": kategori,
        "lokasi": lokasi,
        "deskripsi": deskripsi,
        "status": "Menunggu",
        "foto": fotoUrl,
        "foto_url": fotoUrl,
        "created_at": FieldValue.serverTimestamp(),
      });

      final userDoc = await FirebaseFirestore.instance
          .collection("users")
          .doc(uid)
          .get();

      final nama = userDoc.data()?["name"] ?? "Mahasiswa";

      await FirebaseFirestore.instance.collection("notifications").add({
        "role": "admin",
        "title": "Pengaduan Baru",
        "message": "$nama mengirim pengaduan \"$judul\"",
        "user_id": uid,
        "pengaduan_id": doc.id,
        "is_read": false,
        "created_at": FieldValue.serverTimestamp(),
      });

      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> edit({
    required String id,
    required String judul,
    required String kategori,
    required String lokasi,
    required String deskripsi,
  }) async {
    try {
      await FirebaseFirestore.instance.collection("pengaduan").doc(id).update({
        "judul": judul,
        "kategori": kategori,
        "lokasi": lokasi,
        "deskripsi": deskripsi,
      });

      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  // ==========================
  // Hapus
  // ==========================
  Future<bool> hapus(String id) async {
    try {
      await FirebaseFirestore.instance.collection("pengaduan").doc(id).delete();

      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }
}
