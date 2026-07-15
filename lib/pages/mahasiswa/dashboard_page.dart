import 'package:flutter/material.dart';

import '../../config/app_color.dart';
import 'widgets/statistic_card.dart';
import 'widgets/pengaduan_card.dart';
import 'widgets/app_drawer.dart';
import 'tambah_pengaduan_page.dart';
import 'riwayat_page.dart';
import '../../services/pengaduan_service.dart';
import '../../models/pengaduan_model.dart';
import '../../services/auth_service.dart';
import 'notification_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;
  final AuthService authService = AuthService();
  final PengaduanService service = PengaduanService();

  String namaUser = "";

  late Future<List<PengaduanModel>> futurePengaduan;

  @override
  void initState() {
    super.initState();

    futurePengaduan = service.getPengaduan();
    loadUser();
  }

  Future<void> loadUser() async {
    final user = await authService.getUser();

    debugPrint("===== USER =====");
    debugPrint("ID    : ${user.id}");
    debugPrint("Nama  : ${user.name}");
    debugPrint("NIM   : ${user.nim}");
    debugPrint("Email : ${user.email}");
    debugPrint("Role  : ${user.role}");

    setState(() {
      namaUser = user.name;
    });
  }

  Widget getCurrentPage() {
    switch (selectedIndex) {
      case 0:
        return dashboardContent();

      case 1:
        return const TambahPengaduanPage();

      case 2:
        return const RiwayatPage();

      case 3:
        return const NotifikasiPage();

      default:
        return dashboardContent();
    }
  }

  Widget dashboardContent() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Halo, $namaUser 👋",
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 4),

            const Text(
              "Selamat Datang di CampusCare",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 24),

            FutureBuilder<List<PengaduanModel>>(
              future: futurePengaduan,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text(snapshot.error.toString()));
                }

                final data = snapshot.data ?? [];

                final menunggu = data
                    .where((e) => e.status == "Menunggu")
                    .length;

                final diproses = data
                    .where((e) => e.status == "Diproses")
                    .length;

                final selesai = data.where((e) => e.status == "Selesai").length;

                return Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: StatisticCard(
                        title: "Menunggu",
                        total: menunggu,
                        icon: Icons.hourglass_empty,
                        color: Color.fromARGB(255, 116, 128, 141),
                      ),
                    ),

                    const SizedBox(width: 12),

                    SizedBox(
                      width: double.infinity,
                      child: StatisticCard(
                        title: "Diproses",
                        total: diproses,
                        icon: Icons.build_circle_outlined,
                        color: Color.fromARGB(255, 34, 104, 179),
                      ),
                    ),

                    const SizedBox(width: 12),

                    SizedBox(
                      width: double.infinity,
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

            FutureBuilder<List<PengaduanModel>>(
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

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: data.length > 5 ? 5 : data.length,
                  itemBuilder: (context, index) {
                    return PengaduanCard(pengaduan: data[index]);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      appBar: AppBar(
        title: Text(
          selectedIndex == 0
              ? "Dashboard"
              : selectedIndex == 1
              ? "Tambah Pengaduan"
              : selectedIndex == 2
              ? "Riwayat Pengaduan"
              : "Notifikasi",
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      drawer: AppDrawer(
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
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text("Batal"),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context, true),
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

      body: getCurrentPage(),
    );
  }
}
