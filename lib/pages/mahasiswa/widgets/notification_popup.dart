import 'package:flutter/material.dart';

import '../../../models/notification_model.dart';
import '../../../services/notification_service.dart';
import 'package:timeago/timeago.dart' as timeago;

class NotificationPopup extends StatefulWidget {
  const NotificationPopup({super.key});

  @override
  State<NotificationPopup> createState() => _NotificationPopupState();
}

class _NotificationPopupState extends State<NotificationPopup> {
  final NotificationService service = NotificationService();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Container(
        width: 420,

        constraints: const BoxConstraints(maxHeight: 420),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 18)],
        ),

        child: Column(
          children: [
            // HEADER
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),

              child: const Row(
                children: [
                  Icon(Icons.notifications),

                  SizedBox(width: 12),

                  Text(
                    "Notifikasi",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            Expanded(
              child: FutureBuilder<List<NotificationModel>>(
                future: service.getNotifications(),

                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return Center(child: Text(snapshot.error.toString()));
                  }

                  final data = snapshot.data ?? [];

                  if (data.isEmpty) {
                    return const Center(child: Text("Belum ada notifikasi."));
                  }

                  return ListView.builder(
                    itemCount: data.length,

                    itemBuilder: (context, index) {
                      final item = data[index];

                      return Column(
                        children: [
                          Container(
                            color: item.isRead
                                ? Colors.white
                                : Colors.blue.shade50,

                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 8,
                              ),

                              leading: CircleAvatar(
                                backgroundColor:
                                    item.message.contains("Selesai")
                                    ? Color.fromARGB(255, 2, 37, 96)
                                    : item.message.contains("Diproses")
                                    ? Color.fromARGB(255, 181, 217, 255)
                                    : Color.fromARGB(255, 229, 238, 247),

                                child: Icon(
                                  item.message.contains("Selesai")
                                      ? Icons.check_circle
                                      : item.message.contains("Diproses")
                                      ? Icons.build
                                      : Icons.hourglass_empty,

                                  color: item.message.contains("Selesai")
                                      ? Color.fromARGB(255, 235, 235, 235)
                                      : item.message.contains("Diproses")
                                      ? Color.fromARGB(255, 26, 53, 83)
                                      : Color.fromARGB(255, 128, 128, 128),
                                ),
                              ),

                              title: Text(
                                item.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),

                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.message),

                                  const SizedBox(height: 6),

                                  Text(
                                    timeago.format(
                                      DateTime.parse(item.createdAt),
                                    ),
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const Divider(height: 1),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
