import 'package:flutter/material.dart';
import '../../../config/app_color.dart';

class AdminSidebar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const AdminSidebar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),

            const Icon(
              Icons.admin_panel_settings,
              size: 60,
              color: AppColor.primary,
            ),

            const SizedBox(height: 10),

            const Text(
              "CampusCare",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 40),

            menuItem(
              index: 0,
              icon: Icons.dashboard_outlined,
              title: "Dashboard",
            ),

            menuItem(
              index: 1,
              icon: Icons.assignment_outlined,
              title: "Kelola Pengaduan",
            ),

            menuItem(
              index: 2,
              icon: Icons.people_outline,
              title: "Kelola Mahasiswa",
            ),

            menuItem(
              index: 3,
              icon: Icons.notifications_none,
              title: "Notifikasi",
            ),

            const Spacer(),

            menuItem(index: 4, icon: Icons.logout, title: "Logout"),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget menuItem({
    required int index,
    required IconData icon,
    required String title,
  }) {
    final selected = selectedIndex == index;

    return InkWell(
      onTap: () => onItemSelected(index),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        decoration: BoxDecoration(
          color: selected ? AppColor.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(icon, color: selected ? Colors.white : Colors.black87),

            const SizedBox(width: 15),

            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
