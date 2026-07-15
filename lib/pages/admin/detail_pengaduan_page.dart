import 'package:flutter/material.dart';

import '../../config/app_color.dart';
import '../../models/pengaduan_model.dart';
import '../../services/admin_service.dart';
import 'full_image_page.dart';

class DetailPengaduanPage extends StatefulWidget {
  final PengaduanModel pengaduan;

  const DetailPengaduanPage({super.key, required this.pengaduan});

  @override
  State<DetailPengaduanPage> createState() => _DetailPengaduanPageState();
}

class _DetailPengaduanPageState extends State<DetailPengaduanPage> {
  final AdminService service = AdminService();

  bool loading = false;

  late String status;

  @override
  void initState() {
    super.initState();
    status = widget.pengaduan.status;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      appBar: AppBar(
        title: const Text("Detail Pengaduan"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Center(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxWidth = constraints.maxWidth < 700
                ? constraints.maxWidth - 32
                : 700.0;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: 700,
                  minHeight: constraints.maxHeight,
                ),
                child: Container(
                  width: maxWidth,
                  margin: const EdgeInsets.symmetric(vertical: 16),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.pengaduan.judul,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text("Kategori : ${widget.pengaduan.kategori}"),

                      const SizedBox(height: 10),

                      Text("Lokasi : ${widget.pengaduan.lokasi}"),

                      const SizedBox(height: 20),

                      const Text(
                        "Deskripsi",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      const SizedBox(height: 8),

                      Text(widget.pengaduan.deskripsi),

                      const SizedBox(height: 25),

                      const Text(
                        "Status",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      const SizedBox(height: 10),

                      DropdownButtonFormField<String>(
                        initialValue: status,
                        items: const [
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
                            status = value!;
                          });
                        },
                      ),
                      const SizedBox(height: 20),

                      const Text(
                        "Foto Pengaduan",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 10),

                      if (widget.pengaduan.fotoUrl != null &&
                          widget.pengaduan.fotoUrl!.isNotEmpty)
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => FullImagePage(
                                  imageUrl: widget.pengaduan.fotoUrl!,
                                ),
                              ),
                            );
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.network(
                              widget.pengaduan.fotoUrl!,
                              width: double.infinity,
                              height: 250,
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                      else
                        Container(
                          height: 250,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Center(
                            child: Icon(Icons.image_not_supported, size: 60),
                          ),
                        ),

                      const SizedBox(height: 24),

                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: loading
                              ? null
                              : () async {
                                  setState(() {
                                    loading = true;
                                  });

                                  final success = await service.updateStatus(
                                    id: widget.pengaduan.id,
                                    status: status,
                                  );

                                  print("ID: ${widget.pengaduan.id}");
                                  print("Status Baru: $status");
                                  print("Success: $success");

                                  if (!mounted) return;

                                  setState(() {
                                    loading = false;
                                  });

                                  if (success) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Status berhasil diperbarui.",
                                        ),
                                        backgroundColor: Colors.green,
                                      ),
                                    );

                                    Navigator.pop(context, true);
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Gagal memperbarui status.",
                                        ),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  }
                                },
                          child: loading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : const Text("Update Status"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
