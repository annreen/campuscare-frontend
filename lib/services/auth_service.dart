import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class AuthService {
  // ==========================
  // LOGIN
  // ==========================
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      // Login ke Firebase Authentication
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user!.uid;

      // Ambil data user dari Firestore
      final doc = await FirebaseFirestore.instance
          .collection("users")
          .doc(uid)
          .get();

      if (!doc.exists) {
        return {"success": false, "message": "Data pengguna tidak ditemukan."};
      }

      final data = doc.data()!;

      final user = UserModel(
        id: uid,
        name: data["name"],
        nim: data["nim"],
        email: data["email"],
        role: data["role"],
      );

      await saveUser(user);

      return {"success": true, "user": user, "message": "Login berhasil"};
    } on FirebaseAuthException catch (e) {
      String message = "Login gagal";

      if (e.code == "user-not-found") {
        message = "Email tidak terdaftar";
      } else if (e.code == "wrong-password") {
        message = "Password salah";
      } else if (e.code == "invalid-credential") {
        message = "Email atau password salah";
      }

      return {"success": false, "message": message};
    }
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
    try {
      if (password != passwordConfirmation) {
        return {"success": false, "message": "Konfirmasi password tidak sama."};
      }

      // Membuat akun Firebase Authentication
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      final uid = credential.user!.uid;

      // Simpan data user ke Firestore
      await FirebaseFirestore.instance.collection("users").doc(uid).set({
        "name": name,
        "nim": nim,
        "email": email,
        "role": "mahasiswa",
      });

      final user = UserModel(
        id: uid,
        name: name,
        nim: nim,
        email: email,
        role: "mahasiswa",
      );

      await saveUser(user);

      return {"success": true, "user": user, "message": "Registrasi berhasil"};
    } on FirebaseAuthException catch (e) {
      String message = "Registrasi gagal";

      if (e.code == "email-already-in-use") {
        message = "Email sudah digunakan.";
      } else if (e.code == "weak-password") {
        message = "Password terlalu lemah.";
      }

      return {"success": false, "message": message};
    }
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

    await pref.setString("id", user.id);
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
      id: pref.getString("id") ?? "",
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
    return FirebaseAuth.instance.currentUser != null;
  }

  // ==========================
  // LOGOUT
  // ==========================
  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();

    final pref = await SharedPreferences.getInstance();
    await pref.clear();
  }

  Future<bool> updateProfile({
    required String name,
    required String email,
  }) async {
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;

      await FirebaseFirestore.instance.collection("users").doc(uid).update({
        "name": name,
        "email": email,
      });

      final user = UserModel(
        id: uid,
        name: name,
        nim: (await getUser()).nim,
        email: email,
        role: (await getUser()).role,
      );

      await saveUser(user);

      return true;
    } catch (e) {
      return false;
    }
  }
}
