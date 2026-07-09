class SimpleUserModel {
  final int id;
  final String name;
  final String nim;

  SimpleUserModel({
    required this.id,
    required this.name,
    required this.nim,
  });

  factory SimpleUserModel.fromJson(Map<String, dynamic> json) {
    return SimpleUserModel(
      id: json["id"] ?? 0,
      name: json["name"] ?? "",
      nim: json["nim"] ?? "",
    );
  }
}