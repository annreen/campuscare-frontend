import 'package:flutter/material.dart';
import 'package:web_pengaduan/models/pengaduan_model.dart';

class PengaduanCard extends StatelessWidget {
  final PengaduanModel pengaduan;

  const PengaduanCard({super.key, required this.pengaduan});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Row(
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 196, 229, 254),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.report_problem,
              color: Color.fromARGB(255, 2, 29, 72),
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pengaduan.judul,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  pengaduan.lokasi,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),

            decoration: BoxDecoration(
              color: pengaduan.status == "Menunggu"
                  ? Color.fromARGB(255, 229, 238, 247)
                  : pengaduan.status == "Diproses"
                  ? Color.fromARGB(255, 181, 217, 255)
                  : Color.fromARGB(255, 2, 37, 96),
              borderRadius: BorderRadius.circular(20),
            ),

            child: Text(
              pengaduan.status,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: pengaduan.status == "Menunggu"
                    ? Color.fromARGB(255, 73, 89, 107)
                    : pengaduan.status == "Diproses"
                    ? Color.fromARGB(255, 26, 53, 83)
                    : Color.fromARGB(255, 235, 235, 235),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
