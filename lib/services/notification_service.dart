import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/notification_model.dart';

class NotificationService {
  final firestore = FirebaseFirestore.instance;

  Future<List<NotificationModel>> getNotifications() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final snapshot = await firestore
        .collection("notifications")
        .where("role", isEqualTo: "mahasiswa")
        .where("user_id", isEqualTo: uid)
        .orderBy("created_at", descending: true)
        .get();

    return snapshot.docs
        .map((e) => NotificationModel.fromJson(e.id, e.data()))
        .toList();
  }
}
