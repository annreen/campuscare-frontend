import 'package:flutter/material.dart';

import '../../../models/notification_model.dart';
import '../../../services/admin_notification_service.dart';
import 'package:timeago/timeago.dart' as timeago;

class AdminNotificationPopup extends StatefulWidget {
  const AdminNotificationPopup({super.key});

  @override
  State<AdminNotificationPopup> createState() => _AdminNotificationPopupState();
}

class _AdminNotificationPopupState extends State<AdminNotificationPopup> {
  final AdminNotificationService service = AdminNotificationService();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 460,

      constraints: const BoxConstraints(maxHeight: 460),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 18)],
      ),

      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),

            child: const Row(
              children: [
                Icon(Icons.notifications),

                SizedBox(width: 10),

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

                final data = snapshot.data ?? [];

                if (data.isEmpty) {
                  return const Center(child: Text("Belum ada notifikasi."));
                }

                return ListView.builder(
                  itemCount: data.length,

                  itemBuilder: (context, index) {
                    final item = data[index];

                    return Container(
                      color: item.isRead
                          ? Colors.white
                          : const Color.fromARGB(255, 224, 238, 255),

                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        leading: CircleAvatar(
                          backgroundColor: Color.fromARGB(255, 181, 217, 255),

                          child: const Icon(
                            Icons.campaign,
                            color: Color.fromARGB(255, 73, 89, 107),
                          ),
                        ),

                        title: Text(
                          item.title,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.message),

                            const SizedBox(height: 6),

                            Text(
                              timeago.format(
                                DateTime.parse(item.createdAt),
                                locale: 'id',
                              ),
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
