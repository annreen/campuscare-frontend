import 'package:flutter/material.dart';

import '../../config/app_color.dart';
import '../../models/pengaduan_model.dart';

class DetailPengaduanPage extends StatelessWidget {
  final PengaduanModel pengaduan;

  const DetailPengaduanPage({super.key, required this.pengaduan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Detail Pengaduan",
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 850,
            margin: const EdgeInsets.all(30),
            padding: const EdgeInsets.all(25),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                /// FOTO
                if (pengaduan.fotoUrl != null && pengaduan.fotoUrl!.isNotEmpty)
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              FullImagePage(imageUrl: pengaduan.fotoUrl!),
                        ),
                      );
                    },

                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),

                      child: Image.network(
                        pengaduan.fotoUrl!,
                        height: 300,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                const SizedBox(height: 30),

                buildItem("Judul", pengaduan.judul),

                buildItem("Kategori", pengaduan.kategori),

                buildItem("Lokasi", pengaduan.lokasi),

                buildItem("Deskripsi", pengaduan.deskripsi),

                buildItem(
                  "Tanggal",
                  pengaduan.createdAt != null
                      ? "${pengaduan.createdAt!.toDate().day}/${pengaduan.createdAt!.toDate().month}/${pengaduan.createdAt!.toDate().year}"
                      : "-",
                ),

                const SizedBox(height: 20),

                Align(
                  alignment: Alignment.centerRight,

                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),

                    decoration: BoxDecoration(
                      color: pengaduan.status == "Menunggu"
                          ? Color.fromARGB(255, 229, 238, 247)
                          : pengaduan.status == "Diproses"
                          ? Color.fromARGB(255, 181, 217, 255)
                          : Color.fromARGB(255, 2, 37, 96),

                      borderRadius: BorderRadius.circular(30),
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(value, style: const TextStyle(fontSize: 17)),
        ],
      ),
    );
  }
}

class FullImagePage extends StatelessWidget {
  final String imageUrl;

  const FullImagePage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(backgroundColor: Colors.black),

      body: Center(child: InteractiveViewer(child: Image.network(imageUrl))),
    );
  }
}
