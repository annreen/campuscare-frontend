import 'package:flutter/material.dart';

import '../../models/pengaduan_model.dart';
import '../../services/pengaduan_service.dart';
import '../../config/app_color.dart';
import 'detail_pengaduan_page.dart';

class RiwayatPage extends StatefulWidget {
  const RiwayatPage({super.key});

  @override
  State<RiwayatPage> createState() => _RiwayatPageState();
}

class _RiwayatPageState extends State<RiwayatPage> {
  final PengaduanService service = PengaduanService();

  late Future<List<PengaduanModel>> futurePengaduan;

  @override
  void initState() {
    super.initState();

    futurePengaduan = service.getPengaduan();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      body: Padding(
        padding: const EdgeInsets.all(35),

        child: FutureBuilder<List<PengaduanModel>>(
          future: futurePengaduan,

          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text(snapshot.error.toString()));
            }

            final data = snapshot.data ?? [];

            if (data.isEmpty) {
              return const Center(child: Text("Belum ada pengaduan."));
            }

            return RefreshIndicator(
              color: AppColor.primary,

              onRefresh: () async {
                setState(() {
                  futurePengaduan = service.getPengaduan();
                });

                await futurePengaduan;
              },

              child: ListView.builder(
                itemCount: data.length,

                itemBuilder: (context, index) {
                  final item = data[index];

                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailPengaduanPage(pengaduan: item),
                        ),
                      );
                    },
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 950),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.03),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.judul,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 18,
                                  color: Colors.grey,
                                ),
                                const SizedBox(width: 6),
                                Text(item.lokasi),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Text("Kategori : ${item.kategori}"),
                            const SizedBox(height: 8),
                            Text(
                              item.createdAt != null
                                  ? "${item.createdAt!.toDate().day.toString().padLeft(2, '0')}/"
                                        "${item.createdAt!.toDate().month.toString().padLeft(2, '0')}/"
                                        "${item.createdAt!.toDate().year}"
                                  : "-",
                              style: const TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 15),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: item.status == "Menunggu"
                                      ? Color.fromARGB(255, 229, 238, 247)
                                      : item.status == "Diproses"
                                      ? Color.fromARGB(255, 181, 217, 255)
                                      : Color.fromARGB(255, 2, 37, 96),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Text(
                                  item.status,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: item.status == "Menunggu"
                                        ? Color.fromARGB(255, 73, 89, 107)
                                        : item.status == "Diproses"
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
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
