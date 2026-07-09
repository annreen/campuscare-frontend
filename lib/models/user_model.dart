class UserModel {
  final int id;
  final String name;
  final String email;
  final String nim;
  final String role;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.nim,
    required this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"] ?? 0,
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      nim: json["nim"] ?? "",
      role: json["role"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "nim": nim,
      "role": role,
    };
  }
}