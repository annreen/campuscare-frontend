import 'package:flutter/material.dart';

import '../../config/app_color.dart';
import '../../models/user_model.dart';

class DetailMahasiswaPage extends StatelessWidget {
  final UserModel user;

  const DetailMahasiswaPage({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      appBar: AppBar(
        title: const Text("Detail Mahasiswa"),
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: Center(
        child: Container(
          width: 650,
          padding: const EdgeInsets.all(30),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              CircleAvatar(
                radius: 45,
                backgroundColor: AppColor.primary.withOpacity(.15),
                child: const Icon(
                  Icons.person,
                  size: 50,
                  color: AppColor.primary,
                ),
              ),

              const SizedBox(height: 25),

              buildItem("Nama", user.name),

              buildItem("NIM", user.nim),

              buildItem("Email", user.email),

              buildItem("Role", user.role),

            ],
          ),
        ),
      ),
    );
  }

  Widget buildItem(String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            value,
            style: const TextStyle(fontSize: 17),
          ),

          const Divider(),

        ],
      ),
    );
  }
}