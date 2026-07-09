import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api.dart';
import '../models/notification_model.dart';
import 'auth_service.dart';

class AdminNotificationService {
  final AuthService authService = AuthService();

  Future<List<NotificationModel>> getNotifications() async {
    final token = await authService.getToken();

    final response = await http.get(
      Uri.parse(Api.adminNotifications),
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      return (json["data"] as List)
          .map((e) => NotificationModel.fromJson(e))
          .toList();
    }

    return [];
  }

  Future<void> readAll() async {
    final token = await authService.getToken();

    await http.put(
      Uri.parse(Api.adminReadNotifications),
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
      },
    );
  }
}