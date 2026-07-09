import 'package:flutter/material.dart';
import '../../../models/notification_model.dart';
import '../../../services/admin_notification_service.dart';
import 'admin_notification_popup.dart';

class AdminHeader extends StatefulWidget {
  const AdminHeader({super.key});

  @override
  State<AdminHeader> createState() => _AdminHeaderState();
}

class _AdminHeaderState extends State<AdminHeader> {
  final AdminNotificationService service = AdminNotificationService();

  late Future<List<NotificationModel>> futureNotification;

  final GlobalKey notificationKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    futureNotification = service.getNotifications();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                "Dashboard Admin",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 8),

              Text(
                "Kelola seluruh pengaduan mahasiswa.",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ],
          ),
        ),

        FutureBuilder<List<NotificationModel>>(
          future: futureNotification,

          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }

            if (snapshot.hasError) {
              return const Icon(Icons.error, color: Colors.red);
            }
            final data = snapshot.data ?? [];

            final unread = data.where((e) => !e.isRead).length;

            return Stack(
              clipBehavior: Clip.none,

              children: [
                IconButton(
                  key: notificationKey,

                  onPressed: () async {
                    final RenderBox button =
                        notificationKey.currentContext!.findRenderObject()
                            as RenderBox;

                    final RenderBox overlay =
                        Overlay.of(context).context.findRenderObject()
                            as RenderBox;

                    final position = RelativeRect.fromRect(
                      Rect.fromPoints(
                        button.localToGlobal(Offset.zero, ancestor: overlay),

                        button.localToGlobal(
                          button.size.bottomRight(Offset.zero),
                          ancestor: overlay,
                        ),
                      ),

                      Offset.zero & overlay.size,
                    );

                    await showMenu(
                      context: context,
                      color: Colors.transparent,
                      elevation: 0,
                      position: position,
                      items: [
                        PopupMenuItem(
                          enabled: false,
                          padding: EdgeInsets.zero,
                          child: AdminNotificationPopup(),
                        ),
                      ],
                    );

                    await service.readAll();

                    setState(() {
                      futureNotification = service.getNotifications();
                    });

                    setState(() {
                      futureNotification = service.getNotifications();
                    });
                  },

                  icon: const Icon(Icons.notifications, size: 28),
                ),

                if (unread > 0)
                  Positioned(
                    right: 2,

                    top: 2,

                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),

                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),

                      child: Text(
                        unread.toString(),

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
