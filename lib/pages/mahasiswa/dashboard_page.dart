import 'package:flutter/material.dart';

import '../../config/app_color.dart';

import 'widgets/dashboard_header.dart';
import 'widgets/statistic_card.dart';
import 'widgets/pengaduan_card.dart';
import 'widgets/sidebar.dart';
import 'tambah_pengaduan_page.dart';
import 'riwayat_page.dart';
import '../../services/pengaduan_service.dart';
import '../../models/pengaduan_model.dart';
import '../../services/auth_service.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;
  final AuthService authService = AuthService();
  final PengaduanService service = PengaduanService();

  late Future<List<PengaduanModel>> futurePengaduan;

  @override
  void initState() {
    super.initState();

    futurePengaduan = service.getPengaduan();
  }

  Widget getCurrentPage() {
    switch (selectedIndex) {
      case 0:
        return dashboardContent();

      case 1:
        return const TambahPengaduanPage();

      case 2:
        return const RiwayatPage();

      default:
        return dashboardContent();
    }
  }

  Widget dashboardContent() {
    return Padding(
      padding: const EdgeInsets.all(35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DashboardHeader(),

          const SizedBox(height: 30),

          FutureBuilder<List<PengaduanModel>>(
            future: futurePengaduan,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return const Text("Gagal memuat dashboard");
              }

              final data = snapshot.data ?? [];

              final menunggu = data.where((e) => e.status == "Menunggu").length;

              final diproses = data.where((e) => e.status == "Diproses").length;

              final selesai = data.where((e) => e.status == "Selesai").length;

              return Row(
                children: [
                  Expanded(
                    child: StatisticCard(
                      title: "Menunggu",
                      total: menunggu,
                      icon: Icons.hourglass_empty,
                      color: Color.fromARGB(255, 116, 128, 141),
                    ),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    child: StatisticCard(
                      title: "Diproses",
                      total: diproses,
                      icon: Icons.build_circle_outlined,
                      color: Color.fromARGB(255, 34, 104, 179),
                    ),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    child: StatisticCard(
                      title: "Selesai",
                      total: selesai,
                      icon: Icons.check_circle_outline,
                      color: Color.fromARGB(255, 0, 47, 128),
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 35),

          const Text(
            "Pengaduan Terbaru",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: FutureBuilder<List<PengaduanModel>>(
              future: futurePengaduan,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return const Center(child: Text("Gagal memuat data"));
                }

                final data = snapshot.data ?? [];

                if (data.isEmpty) {
                  return const Center(child: Text("Belum ada pengaduan."));
                }

                return ListView.builder(
                  itemCount: data.length > 5 ? 5 : data.length,
                  itemBuilder: (context, index) {
                    return PengaduanCard(pengaduan: data[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      body: Row(
        children: [
          // Sidebar
          Sidebar(
            selectedIndex: selectedIndex,
            onItemSelected: (index) async {
              if (index == 4) {
                final logout = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Logout"),
                    content: const Text("Apakah kamu yakin ingin keluar?"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context, false);
                        },
                        child: const Text("Batal"),
                      ),

                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context, true);
                        },
                        child: const Text("Logout"),
                      ),
                    ],
                  ),
                );

                if (logout == true) {
                  await authService.logout();

                  if (!mounted) return;

                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    "/login",
                    (route) => false,
                  );
                }

                return;
              }

              setState(() {
                selectedIndex = index;
              });
            },
          ),
          Expanded(child: getCurrentPage()),
        ],
      ),
    );
  }
}
