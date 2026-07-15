class NotificationModel {
  final String id;
  final String userId;
  final String title;
  final String message;
  final bool isRead;
  final DateTime? createdAt;

  NotificationModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.message,
    required this.isRead,
    required this.createdAt,
  });

  factory NotificationModel.fromJson(
    String id,
    Map<String, dynamic> json,
  ) {
    return NotificationModel(
      id: id,
      userId: json["user_id"] ?? "",
      title: json["title"] ?? "",
      message: json["message"] ?? "",
      isRead: json["is_read"] ?? false,
      createdAt: json["created_at"]?.toDate(),
    );
  }
}