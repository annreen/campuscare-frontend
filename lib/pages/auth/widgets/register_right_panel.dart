import 'package:flutter/material.dart';

import '../../../config/app_text_style.dart';
import '../../../services/auth_service.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_textfield.dart';

import '../login_page.dart';

class RegisterRightPanel extends StatefulWidget {
  const RegisterRightPanel({super.key});

  @override
  State<RegisterRightPanel> createState() => _RegisterRightPanelState();
}

class _RegisterRightPanelState extends State<RegisterRightPanel> {
  final AuthService authService = AuthService();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final nimController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  bool loading = false;

  bool obscurePassword = true;
  bool obscureConfirm = true;

  bool agree = false;

  Future<void> register() async {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        nimController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Semua field harus diisi.")));

      return;
    }

    if (passwordController.text != confirmController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Konfirmasi password tidak sama.")),
      );

      return;
    }

    if (!agree) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Silakan setujui syarat dan ketentuan.")),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    final result = await authService.register(
      name: nameController.text.trim(),
      nim: nimController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text,
      passwordConfirmation: confirmController.text,
    );

    setState(() {
      loading = false;
    });

    if (!mounted) return;

    if (result["success"]) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(result["message"])));

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(result["message"])));
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    nimController.dispose();
    passwordController.dispose();
    confirmController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final verticalPadding = screenHeight < 700 ? 10.0 : 16.0;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 55, vertical: verticalPadding),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Daftar Mahasiswa", style: AppTextStyle.title),
              const SizedBox(height: 2),
              Text(
                "Silakan lengkapi data untuk membuat akun CampusCare.",
                style: AppTextStyle.subtitle,
              ),
              const SizedBox(height: 10),
              Text("NAMA LENGKAP", style: AppTextStyle.label),
              const SizedBox(height: 3),
              CustomTextField(
                controller: nameController,
                hintText: "Contoh: Ann Amel Sandi",
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 3),
              Text("EMAIL INSTITUSI", style: AppTextStyle.label),
              const SizedBox(height: 3),
              CustomTextField(
                controller: emailController,
                hintText: "Contoh: annamelsandi@student.ac.id",
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 3),
              Text("NOMOR INDUK MAHASISWA", style: AppTextStyle.label),
              const SizedBox(height: 3),
              CustomTextField(
                controller: nimController,
                hintText: "60200124XXX",
                icon: Icons.badge_outlined,
              ),
              const SizedBox(height: 3),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("PASSWORD", style: AppTextStyle.label),
                        const SizedBox(height: 8),
                        CustomTextField(
                          controller: passwordController,
                          hintText: "Masukkan Password",
                          icon: Icons.lock_outline,
                          obscureText: obscurePassword,
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                obscurePassword = !obscurePassword;
                              });
                            },
                            icon: Icon(
                              obscurePassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("KONFIRMASI", style: AppTextStyle.label),
                        const SizedBox(height: 8),
                        CustomTextField(
                          controller: confirmController,
                          hintText: "Ulangi",
                          icon: Icons.lock_reset_outlined,
                          obscureText: obscureConfirm,
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                obscureConfirm = !obscureConfirm;
                              });
                            },
                            icon: Icon(
                              obscureConfirm
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 3),
              Row(
                children: [
                  Checkbox(
                    value: agree,
                    onChanged: (value) {
                      setState(() {
                        agree = value ?? false;
                      });
                    },
                  ),

                  Expanded(
                    child: Text(
                      "Saya menyetujui syarat dan ketentuan CampusCare.",
                      style: AppTextStyle.subtitle.copyWith(fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              CustomButton(
                text: "Daftar",
                loading: loading,
                onPressed: register,
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.center,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Sudah punya akun?", style: AppTextStyle.body),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Masuk",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
