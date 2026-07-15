import 'package:flutter/material.dart';
import '../../../services/auth_service.dart';
import '../../../models/user_model.dart';
import '../../../config/app_color.dart';
import '../edit_profile_page.dart';

class AppDrawer extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const AppDrawer({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  final AuthService authService = AuthService();

  UserModel? user;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    user = await authService.getUser();

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 180,
              color: AppColor.primary,
              child: SafeArea(
                bottom: false,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircleAvatar(
                      radius: 35,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        size: 35,
                        color: AppColor.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      user?.name ?? "Loading...",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user?.email ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text("Dashboard"),
              selected: widget.selectedIndex == 0,
              onTap: () {
                Navigator.pop(context);
                widget.onItemSelected(0);
              },
            ),

            ListTile(
              leading: const Icon(Icons.add_box_outlined),
              title: const Text("Tambah Pengaduan"),
              selected: widget.selectedIndex == 1,
              onTap: () {
                Navigator.pop(context);
                widget.onItemSelected(1);
              },
            ),

            ListTile(
              leading: const Icon(Icons.history),
              title: const Text("Riwayat"),
              selected: widget.selectedIndex == 2,
              onTap: () {
                Navigator.pop(context);
                widget.onItemSelected(2);
              },
            ),

            ListTile(
              leading: const Icon(Icons.notifications_outlined),
              title: const Text("Notifikasi"),
              selected: widget.selectedIndex == 3,
              onTap: () {
                Navigator.pop(context);
                widget.onItemSelected(3);
              },
            ),

            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text("Edit Profil"),
              onTap: () async {
                Navigator.pop(context);

                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const EditProfilePage()),
                );

                if (mounted) {
                  loadUser();
                }
              },
            ),

            const Spacer(),

            const Divider(),

            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout"),
              onTap: () {
                Navigator.pop(context);
                widget.onItemSelected(4);
              },
            ),
          ],
        ),
      ),
    );
  }
}
