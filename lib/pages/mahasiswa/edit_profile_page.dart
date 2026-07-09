import 'package:flutter/material.dart';

import '../../config/app_color.dart';
import '../../services/auth_service.dart';
import '../../models/user_model.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final AuthService authService = AuthService();

  bool loading = false;

  @override
  void initState() {
    super.initState();

    loadUser();
  }

  Future<void> loadUser() async {
    final user = await AuthService().getUser();

    nameController.text = user.name;
    emailController.text = user.email;

    setState(() {});
  }

  Future<void> saveProfile() async {
    if (nameController.text.isEmpty || emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Nama dan Email wajib diisi.")),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    final success = await authService.updateProfile(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
    );

    setState(() {
      loading = false;
    });

    if (!mounted) return;

    if (success) {
      // Ambil data user lama
      final user = await authService.getUser();

      // Update SharedPreferences dengan data baru
      await authService.saveUser(
        UserModel(
          id: user.id,
          name: nameController.text.trim(),
          email: emailController.text.trim(),
          nim: user.nim,
          role: user.role,
        ),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profil berhasil diperbarui.")),
      );

      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Gagal memperbarui profil.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      appBar: AppBar(title: const Text("Edit Profil")),

      body: Center(
        child: Container(
          width: 650,

          padding: const EdgeInsets.all(30),

          child: Column(
            children: [
              CircleAvatar(
                radius: 45,
                child: Text(
                  nameController.text.isEmpty
                      ? "A"
                      : nameController.text[0].toUpperCase(),
                ),
              ),

              const SizedBox(height: 30),

              TextField(
                controller: nameController,

                decoration: const InputDecoration(labelText: "Nama"),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: emailController,

                decoration: const InputDecoration(labelText: "Email"),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,

                height: 50,

                child: ElevatedButton(
                  onPressed: loading ? null : saveProfile,

                  child: loading
                      ? const CircularProgressIndicator(
                          color: Color.fromARGB(255, 254, 242, 242),
                        )
                      : const Text("Simpan"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
