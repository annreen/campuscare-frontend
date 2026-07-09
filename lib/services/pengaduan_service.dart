import 'dart:convert';
import 'dart:typed_data';
import 'dart:async';

import 'package:http/http.dart' as http;

import '../config/api.dart';
import '../models/pengaduan_model.dart';
import 'auth_service.dart';

class PengaduanService {
  final AuthService authService = AuthService();

  // ==========================
  // Header Authorization
  // ==========================
  Future<Map<String, String>> _header() async {
    final token = await authService.getToken();

    return {"Accept": "application/json", "Authorization": "Bearer $token"};
  }

  // ==========================
  // Dashboard Mahasiswa
  // ==========================
  Future<Map<String, dynamic>> dashboard() async {
    final response = await http.get(
      Uri.parse(Api.dashboard),
      headers: await _header(),
    );

    return jsonDecode(response.body);
  }

  // ==========================
  // Semua Pengaduan
  // ==========================
  Future<List<PengaduanModel>> getPengaduan() async {
    final response = await http.get(
      Uri.parse(Api.pengaduan),
      headers: await _header(),
    );

    final json = jsonDecode(response.body);

    List data = json["data"];

    return data.map((e) => PengaduanModel.fromJson(e)).toList();
  }

  // ==========================
  // Detail Pengaduan
  // ==========================
  Future<PengaduanModel> detail(int id) async {
    final response = await http.get(
      Uri.parse("${Api.pengaduan}/$id"),
      headers: await _header(),
    );

    final json = jsonDecode(response.body);

    return PengaduanModel.fromJson(json["data"]);
  }

  // ==========================
  // Tambah Pengaduan
  // ==========================
  Future<bool> tambah({
    required String judul,
    required String kategori,
    required String lokasi,
    required String deskripsi,
    Uint8List? foto,
    String? fileName,
  }) async {
    final token = await authService.getToken();

    final request = http.MultipartRequest("POST", Uri.parse(Api.pengaduan));

    request.headers["Authorization"] = "Bearer $token";
    request.headers["Accept"] = "application/json";

    request.fields["judul"] = judul;
    request.fields["kategori"] = kategori;
    request.fields["lokasi"] = lokasi;
    request.fields["deskripsi"] = deskripsi;

    if (foto != null) {
      request.files.add(
        http.MultipartFile.fromBytes(
          "foto",
          foto,
          filename: fileName ?? "foto.jpg",
        ),
      );
    }

    try {
      final streamedResponse = await request.send().timeout(
        const Duration(seconds: 30),
      );

      final responseBody = await streamedResponse.stream.bytesToString();
      // Consider 200 or 201 as success from Laravel
      if (streamedResponse.statusCode == 200 ||
          streamedResponse.statusCode == 201) {
        return true;
      } else {
        throw Exception(
          "Status: ${streamedResponse.statusCode}\n$responseBody",
        );
      }
    } on TimeoutException {
      // request timed out
      return false;
    } catch (_) {
      return false;
    }
  }

  // ==========================
  // Hapus
  // ==========================
  Future<bool> hapus(int id) async {
    final response = await http.delete(
      Uri.parse("${Api.pengaduan}/$id"),
      headers: await _header(),
    );

    return response.statusCode == 200;
  }
}
