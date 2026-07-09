import 'package:flutter/material.dart';

import '../../../config/app_color.dart';
import '../../../config/app_text_style.dart';

class Sidebar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const Sidebar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 250),
      color: const Color(0xffF5F2EE),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo
          Row(
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: AppColor.primary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.fact_check_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  "CampusCare",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.logo.copyWith(fontSize: 18),
                ),
              ),
            ],
          ),

          const SizedBox(height: 45),

          _menuItem(
            index: 0,
            icon: Icons.dashboard_outlined,
            title: "Dashboard",
          ),

          const SizedBox(height: 8),

          _menuItem(
            index: 1,
            icon: Icons.assignment_outlined,
            title: "Pengaduan",
          ),

          const SizedBox(height: 8),

          _menuItem(index: 2, icon: Icons.history, title: "Riwayat"),

          const SizedBox(height: 8),

          const Spacer(),
        ],
      ),
    );
  }

  Widget _menuItem({
    required int index,
    required IconData icon,
    required String title,
    bool isLogout = false,
  }) {
    final selected = selectedIndex == index;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => onItemSelected(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: selected
              ? AppColor.primary.withOpacity(.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isLogout
                  ? const Color.fromARGB(255, 3, 13, 78)
                  : selected
                  ? AppColor.primary
                  : Colors.grey[700],
            ),

            const SizedBox(width: 14),

            Text(
              title,
              style: TextStyle(
                fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                color: isLogout
                    ? Color.fromARGB(255, 3, 13, 78)
                    : selected
                    ? AppColor.primary
                    : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
