import 'package:flutter/material.dart';

import '../../config/app_color.dart';
import '../../config/app_text_style.dart';
import '../../widgets/custom_textfield.dart';
import '../../services/pengaduan_service.dart';

import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';

class TambahPengaduanPage extends StatefulWidget {
  final VoidCallback? onSuccess;

  const TambahPengaduanPage({super.key, this.onSuccess});

  @override
  State<TambahPengaduanPage> createState() => _TambahPengaduanPageState();
}

class _TambahPengaduanPageState extends State<TambahPengaduanPage> {
  final _formKey = GlobalKey<FormState>();
  final PengaduanService pengaduanService = PengaduanService();
  bool loading = false;
  String loadingText = "Mengirim pengaduan...";
  final judulController = TextEditingController();
  final lokasiController = TextEditingController();
  final deskripsiController = TextEditingController();

  String? kategori;
  PlatformFile? selectedFile;
  Uint8List? imageBytes;

  Future<void> pilihFoto() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true,
    );

    if (result != null) {
      final file = result.files.first;

      // Maksimal 5 MB
      if (file.size > 5 * 1024 * 1024) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Ukuran foto maksimal 5 MB."),
            backgroundColor: Colors.red,
          ),
        );

        return;
      }

      setState(() {
        selectedFile = file;
        imageBytes = file.bytes;
      });
    }
  }

  Future<void> submitPengaduan() async {
    if (!_formKey.currentState!.validate()) return;

    if (kategori == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Silakan pilih kategori.")));
      return;
    }

    setState(() {
      loading = true;
      loadingText = "Mengunggah foto...";
    });

    bool success = false;

    try {
      success = await pengaduanService.tambah(
        judul: judulController.text.trim(),
        kategori: kategori!,
        lokasi: lokasiController.text.trim(),
        deskripsi: deskripsiController.text.trim(),
        image: imageBytes,
        fileName: selectedFile?.name,
      );
    } catch (e) {
      debugPrint('submitPengaduan error: $e');
      success = false;
      if (mounted) {
        setState(() {
          loadingText = "Menyimpan pengaduan...";
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Pengaduan berhasil dikirim."),
          backgroundColor: Colors.green,
        ),
      );

      judulController.clear();
      lokasiController.clear();
      deskripsiController.clear();

      setState(() {
        kategori = null;
        imageBytes = null;
        selectedFile = null;
      });

      widget.onSuccess?.call();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Pengaduan gagal dikirim."),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      body: Center(
        child: Container(
          width: 950,

          margin: const EdgeInsets.all(30),

          padding: const EdgeInsets.all(35),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(22),
          ),

          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text("Tambah Pengaduan", style: AppTextStyle.title),

                  const SizedBox(height: 6),

                  Text("Lengkapi data berikut.", style: AppTextStyle.subtitle),

                  const SizedBox(height: 30),

                  Text("JUDUL PENGADUAN", style: AppTextStyle.label),

                  const SizedBox(height: 8),

                  CustomTextField(
                    controller: judulController,
                    hintText: "Contoh: AC Lab Rusak",
                    icon: Icons.edit_note_outlined,
                  ),

                  const SizedBox(height: 20),

                  Text("KATEGORI", style: AppTextStyle.label),

                  const SizedBox(height: 8),

                  DropdownButtonFormField<String>(
                    initialValue: kategori,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      prefixIcon: const Icon(Icons.category_outlined),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    hint: const Text("Pilih Kategori"),
                    items: const [
                      DropdownMenuItem(value: "AC", child: Text("AC")),
                      DropdownMenuItem(
                        value: "Listrik",
                        child: Text("Listrik"),
                      ),
                      DropdownMenuItem(value: "Toilet", child: Text("Toilet")),
                      DropdownMenuItem(value: "Kursi", child: Text("Kursi")),
                      DropdownMenuItem(value: "Meja", child: Text("Meja")),
                      DropdownMenuItem(
                        value: "Proyektor",
                        child: Text("Proyektor"),
                      ),
                      DropdownMenuItem(
                        value: "Internet",
                        child: Text("Internet"),
                      ),
                      DropdownMenuItem(
                        value: "Lainnya",
                        child: Text("Lainnya"),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        kategori = value;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  Text("LOKASI", style: AppTextStyle.label),

                  const SizedBox(height: 8),

                  CustomTextField(
                    controller: lokasiController,
                    hintText: "Contoh: Lab Komputer 2",
                    icon: Icons.location_on_outlined,
                  ),

                  const SizedBox(height: 20),

                  Text("DESKRIPSI", style: AppTextStyle.label),

                  const SizedBox(height: 8),

                  TextFormField(
                    controller: deskripsiController,
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText:
                          "Jelaskan kondisi fasilitas yang ingin dilaporkan...",
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),
                  Text("FOTO", style: AppTextStyle.label),

                  const SizedBox(height: 8),

                  InkWell(
                    onTap: pilihFoto,
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      width: double.infinity,
                      height: 220,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: imageBytes == null
                              ? Colors.grey.shade300
                              : AppColor.primary,
                          width: imageBytes == null ? 1 : 2,
                        ),
                      ),

                      child: imageBytes == null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(
                                  Icons.cloud_upload_outlined,
                                  size: 60,
                                  color: Colors.grey,
                                ),

                                SizedBox(height: 12),

                                Text(
                                  "Klik untuk memilih gambar",
                                  style: TextStyle(fontSize: 16),
                                ),

                                SizedBox(height: 6),

                                Text(
                                  "JPG, JPEG atau PNG",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            )
                          : Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.memory(
                                    imageBytes!,
                                    width: double.infinity,
                                    height: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),

                                Positioned(
                                  top: 10,
                                  right: 10,
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        selectedFile = null;
                                        imageBytes = null;
                                      });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: const BoxDecoration(
                                        color: Colors.red,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.close,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  if (selectedFile != null) ...[
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        const Icon(
                          Icons.image,
                          color: AppColor.primary,
                          size: 20,
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: Text(
                            selectedFile!.name,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),

                        Text(
                          "${(selectedFile!.size / 1024 / 1024).toStringAsFixed(2)} MB",
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],

                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: loading ? null : submitPengaduan,
                      icon: const Icon(Icons.send_rounded),
                      label: loading
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  loadingText,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            )
                          : const Text(
                              "Kirim Pengaduan",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
