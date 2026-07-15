import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/notification_model.dart';

class AdminNotificationService {
  Future<List<NotificationModel>> getNotifications() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("notifications")
        .where("role", isEqualTo: "admin")
        .orderBy("created_at", descending: true)
        .get();

    return snapshot.docs.map((doc) {
      return NotificationModel.fromJson(doc.id, {"id": doc.id, ...doc.data()});
    }).toList();
  }

  Future<void> readAll() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("notifications")
        .where("is_read", isEqualTo: false)
        .get();

    for (var doc in snapshot.docs) {
      await doc.reference.update({"is_read": true});
    }
  }
}
