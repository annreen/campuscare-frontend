import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api.dart';
import '../models/pengaduan_model.dart';
import 'auth_service.dart';
import '../models/statistik_model.dart';
import '../models/user_model.dart';

class AdminService {
  Future<List<PengaduanModel>> getSemuaPengaduan({
    String search = "",
    String status = "",
    String lokasi = "",
  }) async {
    final token = await AuthService().getToken();

    final response = await http.get(
      Uri.parse(
        "${Api.adminPengaduan}"
        "?search=$search"
        "&status=$status"
        "&lokasi=$lokasi",
      ),
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      return (json["data"] as List)
          .map((e) => PengaduanModel.fromJson(e))
          .toList();
    }

    throw Exception("Gagal mengambil data pengaduan");
  }

  Future<StatistikModel> getStatistik() async {
    final token = await AuthService().getToken();

    final response = await http.get(
      Uri.parse(Api.statistik),
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      return StatistikModel.fromJson(json["data"]);
    }

    throw Exception("Gagal mengambil statistik");
  }

  Future<List<PengaduanModel>> getPengaduanTerbaru() async {
    final token = await AuthService().getToken();

    final response = await http.get(
      Uri.parse(Api.adminPengaduan),
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      final data = (json["data"] as List)
          .map((e) => PengaduanModel.fromJson(e))
          .toList();

      return data.take(5).toList();
    }

    throw Exception("Gagal mengambil pengaduan terbaru");
  }

  Future<List<UserModel>> getMahasiswa({String search = ""}) async {
    final token = await AuthService().getToken();

    final response = await http.get(
      Uri.parse("${Api.adminMahasiswa}?search=$search"),
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      return (json["data"] as List).map((e) => UserModel.fromJson(e)).toList();
    }

    throw Exception("Gagal mengambil data mahasiswa");
  }

  Future<bool> hapusMahasiswa(int id) async {
    final token = await AuthService().getToken();

    final response = await http.delete(
      Uri.parse("${Api.adminMahasiswa}/$id"),
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
    );

    return response.statusCode == 200;
  }

  Future<bool> updateStatus({required int id, required String status}) async {
    final token = await AuthService().getToken();

    final response = await http.put(
      Uri.parse("${Api.adminPengaduan}/$id/status"),
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
      body: {"status": status},
    );

    return response.statusCode == 200;
  }
}
