import '../models/pengaduan_model.dart';
import '../models/statistik_model.dart';
import '../models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminService {
  Future<List<PengaduanModel>> getSemuaPengaduan() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("pengaduan")
        .orderBy("created_at", descending: true)
        .get();

    List<PengaduanModel> list = [];

    for (var doc in snapshot.docs) {
      final data = doc.data();

      Map<String, dynamic>? user;

      if (data["user_id"] != null) {
        final userDoc = await FirebaseFirestore.instance
            .collection("users")
            .doc(data["user_id"])
            .get();

        if (userDoc.exists) {
          user = userDoc.data();
        }
      }

      list.add(PengaduanModel.fromJson({"id": doc.id, ...data, "user": user}));
    }

    return list;
  }

  Future<StatistikModel> getStatistik() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("pengaduan")
        .get();

    for (var doc in snapshot.docs) {
      print("ID: ${doc.id}");
      print(doc.data());
    }

    final data = snapshot.docs;

    final total = data.length;

    final menunggu = data
        .where((e) => (e.data()["status"] ?? "") == "Menunggu")
        .length;

    final diproses = data
        .where((e) => (e.data()["status"] ?? "") == "Diproses")
        .length;

    final selesai = data
        .where((e) => (e.data()["status"] ?? "") == "Selesai")
        .length;

    return StatistikModel(
      total: total,
      menunggu: menunggu,
      diproses: diproses,
      selesai: selesai,
    );
  }

  Future<List<PengaduanModel>> getPengaduanTerbaru() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("pengaduan")
        .orderBy("created_at", descending: true)
        .limit(5)
        .get();

    return snapshot.docs.map((doc) {
      return PengaduanModel.fromJson({"id": doc.id, ...doc.data()});
    }).toList();
  }

  Future<List<UserModel>> getMahasiswa() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("users")
        .where("role", isEqualTo: "mahasiswa")
        .get();

    return snapshot.docs.map((doc) {
      return UserModel.fromJson({"id": doc.id, ...doc.data()});
    }).toList();
  }

  Future<bool> hapusMahasiswa(String id) async {
    try {
      await FirebaseFirestore.instance.collection("users").doc(id).delete();

      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> updateStatus({
    required String id,
    required String status,
  }) async {
    try {
      final firestore = FirebaseFirestore.instance;

      // Ambil data pengaduan
      final doc = await firestore.collection("pengaduan").doc(id).get();

      if (!doc.exists) return false;

      final data = doc.data()!;

      final userId = data["user_id"];
      final judul = data["judul"];

      // Update status pengaduan
      await firestore.collection("pengaduan").doc(id).update({
        "status": status,
      });

      // Buat notifikasi
      await firestore.collection("notifications").add({
        "role": "mahasiswa",
        "user_id": userId,
        "title": "Status Pengaduan",
        "message": "Pengaduan \"$judul\" telah diubah menjadi $status.",
        "is_read": false,
        "created_at": FieldValue.serverTimestamp(),
      });

      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }
}
