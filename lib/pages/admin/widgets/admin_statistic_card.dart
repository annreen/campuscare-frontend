import 'package:flutter/material.dart';

class AdminStatisticCard extends StatelessWidget {
  final String title;

  final int total;

  final IconData icon;

  final Color color;

  const AdminStatisticCard({
    super.key,

    required this.title,

    required this.total,

    required this.icon,

    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Row(
        children: [
          CircleAvatar(
            radius: 22,

            backgroundColor: color.withOpacity(.15),

            child: Icon(icon, color: color),
          ),

          const SizedBox(width: 14),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(title, style: const TextStyle(color: Colors.grey)),

              const SizedBox(height: 6),

              Text(
                total.toString(),

                style: const TextStyle(
                  fontSize: 22,

                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
