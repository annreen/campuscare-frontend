class StatistikModel {
  final int total;
  final int menunggu;
  final int diproses;
  final int selesai;

  StatistikModel({
    required this.total,
    required this.menunggu,
    required this.diproses,
    required this.selesai,
  });

  factory StatistikModel.fromJson(Map<String, dynamic> json) {
    return StatistikModel(
      total: json["total"],
      menunggu: json["menunggu"],
      diproses: json["diproses"],
      selesai: json["selesai"],
    );
  }
}