import 'package:flutter/material.dart';

import '../../config/app_color.dart';
import '../../models/notification_model.dart';
import '../../services/admin_notification_service.dart';

class AdminNotificationPage extends StatefulWidget {
  const AdminNotificationPage({super.key});

  @override
  State<AdminNotificationPage> createState() =>
      _AdminNotificationPageState();
}

class _AdminNotificationPageState
    extends State<AdminNotificationPage> {
  final AdminNotificationService service =
      AdminNotificationService();

  late Future<List<NotificationModel>> futureNotification;

  @override
  void initState() {
    super.initState();

    futureNotification = service.getNotifications();
    service.readAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      body: FutureBuilder<List<NotificationModel>>(
        future: futureNotification,

        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

          final data = snapshot.data ?? [];

          if (data.isEmpty) {
            return const Center(
              child: Text("Belum ada notifikasi."),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: data.length,
            itemBuilder: (context, index) {
              final notif = data[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 14),
                elevation: 0,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                        AppColor.primary.withOpacity(.15),
                    child: const Icon(
                      Icons.notifications,
                      color: AppColor.primary,
                    ),
                  ),
                  title: Text(
                    notif.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(notif.message),
                ),
              );
            },
          );
        },
      ),
    );
  }
}