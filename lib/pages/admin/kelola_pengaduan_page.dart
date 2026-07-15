import 'package:flutter/material.dart';

import '../../config/app_color.dart';
import '../../models/pengaduan_model.dart';
import '../../services/admin_service.dart';
import 'detail_pengaduan_page.dart';

class KelolaPengaduanPage extends StatefulWidget {
  const KelolaPengaduanPage({super.key});

  @override
  State<KelolaPengaduanPage> createState() => _KelolaPengaduanPageState();
}

class _KelolaPengaduanPageState extends State<KelolaPengaduanPage> {
  final AdminService service = AdminService();
  final TextEditingController searchController = TextEditingController();
  String selectedStatus = "Semua";

  late Future<List<PengaduanModel>> futurePengaduan;
  @override
  void initState() {
    super.initState();

    futurePengaduan = service.getSemuaPengaduan();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      body: Padding(
        padding: const EdgeInsets.all(35),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Kelola Pengaduan",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text(
              "Lihat dan kelola seluruh laporan mahasiswa.",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 35),

            TextField(
              controller: searchController,

              decoration: InputDecoration(
                hintText: "Cari judul pengaduan...",
                prefixIcon: const Icon(Icons.search),

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),

              onChanged: (value) {
                setState(() {
                  futurePengaduan = service.getSemuaPengaduan();
                });
              },
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                const Text(
                  "Status",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedStatus,
                    isExpanded: true,
                    isDense: true,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(value: "Semua", child: Text("Semua")),
                      DropdownMenuItem(
                        value: "Menunggu",
                        child: Text("Menunggu"),
                      ),
                      DropdownMenuItem(
                        value: "Diproses",
                        child: Text("Diproses"),
                      ),
                      DropdownMenuItem(
                        value: "Selesai",
                        child: Text("Selesai"),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        selectedStatus = value!;
                      });
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            Expanded(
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
                  List<PengaduanModel> filtered = data;
                  if (searchController.text.isNotEmpty) {
                    filtered = filtered.where((e) {
                      return e.judul.toLowerCase().contains(
                        searchController.text.toLowerCase(),
                      );
                    }).toList();
                  }
                  if (selectedStatus != "Semua") {
                    filtered = filtered.where((e) {
                      return e.status == selectedStatus;
                    }).toList();
                  }

                  if (data.isEmpty) {
                    return const Center(child: Text("Belum ada pengaduan."));
                  }

                  return ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];

                      return Card(
                        margin: const EdgeInsets.only(bottom: 16),
                        color: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Color.fromARGB(255, 229, 238, 247),
                            child: const Icon(
                              Icons.report_problem,
                              color: Color.fromARGB(255, 73, 89, 107),
                            ),
                          ),

                          title: Text(item.judul),

                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 6),

                              Row(
                                children: [
                                  const Icon(
                                    Icons.person,
                                    size: 16,
                                    color: Colors.grey,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    item.user?.name ?? "-",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 4),

                              Row(
                                children: [
                                  const Icon(
                                    Icons.badge_outlined,
                                    size: 16,
                                    color: Colors.grey,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(item.user?.nim ?? "-"),
                                ],
                              ),

                              const SizedBox(height: 6),

                              Text("📍 ${item.lokasi}"),

                              const SizedBox(height: 4),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: item.status == "Menunggu"
                                      ? Color.fromARGB(255, 229, 238, 247)
                                      : item.status == "Diproses"
                                      ? Color.fromARGB(255, 181, 217, 255)
                                      : Color.fromARGB(255, 2, 37, 96),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  item.status,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: item.status == "Menunggu"
                                        ? Color.fromARGB(255, 73, 89, 107)
                                        : item.status == "Diproses"
                                        ? Color.fromARGB(255, 26, 53, 83)
                                        : Color.fromARGB(255, 235, 235, 235),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          trailing: SizedBox(
                            height: 36,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                minimumSize: Size.zero,
                              ),
                              onPressed: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        DetailPengaduanPage(pengaduan: item),
                                  ),
                                );

                                setState(() {
                                  futurePengaduan = service.getSemuaPengaduan();
                                });
                              },
                              child: const Text(
                                "Detail",
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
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
      ),
    );
  }
}
