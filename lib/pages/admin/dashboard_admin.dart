import 'package:flutter/material.dart';

import '../../config/app_color.dart';

import 'widgets/admin_sidebar.dart';
import 'widgets/admin_header.dart';
import 'widgets/admin_statistic_card.dart';
import 'kelola_pengaduan_page.dart';
import '../../models/statistik_model.dart';
import '../../models/pengaduan_model.dart';
import '../../services/admin_service.dart';
import 'detail_pengaduan_page.dart';
import 'kelola_mahasiswa_page.dart';
import '../../services/auth_service.dart';
import '../../pages/auth/login_page.dart';

class DashboardAdminPage extends StatefulWidget {
  const DashboardAdminPage({super.key});

  @override
  State<DashboardAdminPage> createState() => _DashboardAdminPageState();
}

class _DashboardAdminPageState extends State<DashboardAdminPage> {
  int selectedIndex = 0;
  final AdminService adminService = AdminService();

  late Future<StatistikModel> futureStatistik;
  late Future<List<PengaduanModel>> futurePengaduan;

  @override
  void initState() {
    super.initState();

    futureStatistik = adminService.getStatistik();
    futurePengaduan = adminService.getPengaduanTerbaru();
  }

  Widget getCurrentPage() {
    switch (selectedIndex) {
      case 0:
        return dashboardContent();

      case 1:
        return const KelolaPengaduanPage();

      case 2:
        return const KelolaMahasiswaPage();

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
          const AdminHeader(),

          const SizedBox(height: 30),

          FutureBuilder<StatistikModel>(
            future: futureStatistik,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text(snapshot.error.toString()));
              }

              final statistik = snapshot.data!;

              return Row(
                children: [
                  Expanded(
                    child: AdminStatisticCard(
                      title: "Total",
                      total: statistik.total,
                      icon: Icons.assignment,
                      color: Colors.indigo,
                    ),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    child: AdminStatisticCard(
                      title: "Menunggu",
                      total: statistik.menunggu,
                      icon: Icons.hourglass_empty,
                      color: Color.fromARGB(255, 116, 128, 141),
                    ),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    child: AdminStatisticCard(
                      title: "Diproses",
                      total: statistik.diproses,
                      icon: Icons.build,
                      color: Color.fromARGB(255, 34, 104, 179),
                    ),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    child: AdminStatisticCard(
                      title: "Selesai",
                      total: statistik.selesai,
                      icon: Icons.check_circle,
                      color: Color.fromARGB(255, 0, 47, 128),
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 40),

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
                  return Center(child: Text(snapshot.error.toString()));
                }

                final data = snapshot.data ?? [];

                if (data.isEmpty) {
                  return const Center(child: Text("Belum ada pengaduan."));
                }

                return ListView.builder(
                  itemCount: data.length,

                  itemBuilder: (context, index) {
                    final item = data[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 15),
                      color: Colors.white,
                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),

                      child: ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  DetailPengaduanPage(pengaduan: item),
                            ),
                          );
                        },
                        leading: CircleAvatar(
                          backgroundColor: Color.fromARGB(255, 196, 229, 254),
                          child: const Icon(
                            Icons.report_problem,
                            color: Color.fromARGB(255, 2, 29, 72),
                          ),
                        ),

                        title: Text(item.judul),

                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),

                            Text(item.lokasi),

                            const SizedBox(height: 8),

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

                        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                      ),
                    );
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
          AdminSidebar(
            selectedIndex: selectedIndex,

            onItemSelected: (index) async {
              if (index == 3) {
                final logout = await showDialog<bool>(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),

                      title: const Row(
                        children: [
                          Icon(
                            Icons.logout,
                            color: Color.fromARGB(255, 3, 13, 78),
                          ),
                          SizedBox(width: 8),
                          Text("Logout"),
                        ],
                      ),

                      content: const Text(
                        "Apakah Anda yakin ingin keluar dari akun ini?",
                      ),

                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text("Batal"),
                        ),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color.fromARGB(255, 9, 29, 72),
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text("Logout"),
                        ),
                      ],
                    );
                  },
                );

                if (logout != true) return;

                await AuthService().logout();

                if (!context.mounted) return;

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                  (route) => false,
                );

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
