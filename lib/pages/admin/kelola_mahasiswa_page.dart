import 'package:flutter/material.dart';
import '../../config/app_color.dart';
import '../../models/user_model.dart';
import '../../services/admin_service.dart';
import 'detail_mahasiswa_page.dart';

class KelolaMahasiswaPage extends StatefulWidget {
  const KelolaMahasiswaPage({super.key});

  @override
  State<KelolaMahasiswaPage> createState() => _KelolaMahasiswaPageState();
}

class _KelolaMahasiswaPageState extends State<KelolaMahasiswaPage> {
  final AdminService adminService = AdminService();
  final TextEditingController searchController = TextEditingController();

  late Future<List<UserModel>> futureMahasiswa;

  @override
  void initState() {
    super.initState();

    futureMahasiswa = adminService.getMahasiswa();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      body: Padding(
        padding: const EdgeInsets.all(35),

        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {});
              },
              decoration: const InputDecoration(
                labelText: "Cari Mahasiswa",
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: FutureBuilder<List<UserModel>>(
                future: futureMahasiswa,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return Center(child: Text(snapshot.error.toString()));
                  }

                  final data = snapshot.data ?? [];
                  List<UserModel> filtered = data;

                  if (searchController.text.isNotEmpty) {
                    filtered = data.where((user) {
                      final keyword = searchController.text
                          .trim()
                          .toLowerCase();

                      return user.name.toLowerCase().contains(keyword) ||
                          user.nim.toLowerCase().contains(keyword) ||
                          user.email.toLowerCase().contains(keyword);
                    }).toList();
                  }

                  if (data.isEmpty) {
                    return const Center(child: Text("Belum ada mahasiswa."));
                  }

                  return ListView.builder(
                    itemCount: filtered.length,

                    itemBuilder: (context, index) {
                      final user = filtered[index];

                      return Card(
                        margin: const EdgeInsets.only(bottom: 15),
                        color: Colors.white,
                        elevation: 0,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),

                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: AppColor.primary.withOpacity(.15),
                            child: const Icon(
                              Icons.person,
                              color: AppColor.primary,
                            ),
                          ),

                          title: Text(user.name),

                          subtitle: Text("${user.nim}\n${user.email}"),

                          isThreeLine: true,

                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,

                            children: [
                              IconButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          DetailMahasiswaPage(user: user),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.visibility_outlined),
                              ),

                              IconButton(
                                onPressed: () async {
                                  final hapus = await showDialog<bool>(
                                    context: context,

                                    builder: (_) => AlertDialog(
                                      title: const Text("Hapus Mahasiswa"),

                                      content: Text(
                                        "Yakin ingin menghapus ${user.name}?",
                                      ),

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

                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.red,
                                          ),

                                          child: const Text("Hapus"),
                                        ),
                                      ],
                                    ),
                                  );

                                  if (hapus != true) return;

                                  final berhasil = await adminService
                                      .hapusMahasiswa(user.id);

                                  if (!mounted) return;

                                  if (berhasil) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Mahasiswa berhasil dihapus.",
                                        ),
                                      ),
                                    );

                                    setState(() {
                                      futureMahasiswa = adminService
                                          .getMahasiswa();
                                    });
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Gagal menghapus mahasiswa.",
                                        ),
                                      ),
                                    );
                                  }
                                },
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                ),
                              ),
                            ],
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
