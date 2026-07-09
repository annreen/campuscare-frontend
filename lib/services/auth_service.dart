import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../config/api.dart';
import '../models/user_model.dart';

class AuthService {
  // ==========================
  // LOGIN
  // ==========================
  Future<Map<String, dynamic>> login({
    required String nim,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(Api.login),
      headers: {"Accept": "application/json"},
      body: {"nim": nim, "password": password},
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      await saveToken(data["token"]);
      await saveUser(UserModel.fromJson(data["user"]));

      return {
        "success": true,
        "user": UserModel.fromJson(data["user"]),
        "message": data["message"],
      };
    }

    return {"success": false, "message": data["message"] ?? "Login gagal"};
  }

  // ==========================
  // REGISTER
  // ==========================
  Future<Map<String, dynamic>> register({
    required String name,
    required String nim,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    final response = await http.post(
      Uri.parse(Api.register),
      headers: {"Accept": "application/json"},
      body: {
        "name": name,
        "nim": nim,
        "email": email,
        "password": password,
        "password_confirmation": passwordConfirmation,
      },
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 201) {
      await saveToken(data["token"]);
      await saveUser(UserModel.fromJson(data["user"]));

      return {
        "success": true,
        "user": UserModel.fromJson(data["user"]),
        "message": data["message"],
      };
    }

    return {"success": false, "message": data["message"] ?? "Registrasi gagal"};
  }

  // ==========================
  // SIMPAN TOKEN
  // ==========================
  Future<void> saveToken(String token) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString("token", token);
  }

  // ==========================
  // SIMPAN TOKEN
  // ==========================
  Future<void> saveUser(UserModel user) async {
    final pref = await SharedPreferences.getInstance();

    await pref.setString("name", user.name);
    await pref.setString("nim", user.nim);
    await pref.setString("email", user.email);
    await pref.setString("role", user.role);
  }

  // ==========================
  // AMBIL TOKEN
  // ==========================
  Future<String?> getToken() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString("token");
  }

  Future<UserModel> getUser() async {
    final pref = await SharedPreferences.getInstance();

    return UserModel(
      id: 0,
      name: pref.getString("name") ?? "",
      nim: pref.getString("nim") ?? "",
      email: pref.getString("email") ?? "",
      role: pref.getString("role") ?? "",
    );
  }

  // ==========================
  // CEK LOGIN
  // ==========================
  Future<bool> isLogin() async {
    final token = await getToken();
    return token != null;
  }

  // ==========================
  // LOGOUT
  // ==========================
  Future<void> logout() async {
    final token = await getToken();

    if (token != null) {
      await http.post(
        Uri.parse(Api.logout),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );
    }

    final pref = await SharedPreferences.getInstance();
    await pref.clear();
  }

  Future<bool> updateProfile({
    required String name,
    required String email,
  }) async {
    final token = await getToken();

    final response = await http.put(
      Uri.parse(Api.profile),
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
      body: jsonEncode({"name": name, "email": email}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      // Simpan data user terbaru ke SharedPreferences
      await saveUser(UserModel.fromJson(data["user"]));

      return true;
    }

    return false;
  }
}
