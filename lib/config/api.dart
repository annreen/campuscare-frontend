class Api {
  static const String baseUrl = "http://127.0.0.1:8000/api";

  // AUTH
  static const String login = "$baseUrl/login";
  static const String register = "$baseUrl/register";
  static const String logout = "$baseUrl/logout";
  static const String profile = "$baseUrl/profile";
  static const String notifications = "$baseUrl/notifications";

  // MAHASISWA
  static const String dashboard = "$baseUrl/dashboard";
  static const String pengaduan = "$baseUrl/pengaduan";

  // ADMIN
  static const String adminDashboard = "$baseUrl/admin/dashboard";
  static const String adminPengaduan = "$baseUrl/admin/pengaduan";
  static const String adminMahasiswa = "$baseUrl/admin/users";
  static const String statistik = "$baseUrl/admin/statistik";
  static const String adminNotifications = "$baseUrl/admin/notifications";

  static const String adminReadNotifications = "$baseUrl/admin/notifications/read-all";
}
