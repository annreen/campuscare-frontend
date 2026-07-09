import 'package:flutter/material.dart';

import '../../../config/app_text_style.dart';
import '../../../services/auth_service.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_textfield.dart';
import '../../../config/app_color.dart';

import '../../mahasiswa/dashboard_page.dart';
import '../../admin/dashboard_admin.dart';
import '../register_page.dart';

class LoginRightPanel extends StatefulWidget {
  const LoginRightPanel({super.key});

  @override
  State<LoginRightPanel> createState() => _LoginRightPanelState();
}

class _LoginRightPanelState extends State<LoginRightPanel> {
  final AuthService authService = AuthService();

  final TextEditingController nimController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool loading = false;
  bool obscure = true;
  bool isAdmin = false;

  Future<void> login() async {
    if (nimController.text.isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Semua field harus diisi.")));
      return;
    }

    setState(() {
      loading = true;
    });

    final result = await authService.login(
      nim: nimController.text.trim(),
      password: passwordController.text,
    );

    setState(() {
      loading = false;
    });

    if (!mounted) return;

    if (result["success"]) {
      final user = result["user"];

      if (user.role == "admin") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const DashboardAdminPage()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const DashboardPage()),
        );
      }
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(result["message"])));
    }
  }

  @override
  void dispose() {
    nimController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final verticalPadding = screenHeight < 700 ? 24.0 : 40.0;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 70, vertical: verticalPadding),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 450),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isAdmin ? "Masuk Admin" : "Masuk Mahasiswa",
                style: AppTextStyle.title,
              ),
              const SizedBox(height: 8),
              Text(
                isAdmin
                    ? "Silakan login sebagai administrator."
                    : "Silakan login menggunakan NIM dan password Anda.",
                style: AppTextStyle.subtitle,
              ),
              Container(
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isAdmin = false;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: !isAdmin
                                ? AppColor.primary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "Mahasiswa",
                            style: TextStyle(
                              color: !isAdmin ? AppColor.white : Colors.black87,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isAdmin = true;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: isAdmin
                                ? AppColor.primary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "Admin",
                            style: TextStyle(
                              color: isAdmin ? Colors.white : Colors.black87,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                isAdmin ? "NOMOR INDUK ADMIN" : "NOMOR INDUK MAHASISWA",
                style: AppTextStyle.label,
              ),
              const SizedBox(height: 8),
              CustomTextField(
                controller: nimController,
                hintText: isAdmin ? "ADMINXXX" : "2310110001",
                icon: Icons.badge_outlined,
              ),
              const SizedBox(height: 16),
              Text("PASSWORD", style: AppTextStyle.label),
              const SizedBox(height: 8),
              CustomTextField(
                controller: passwordController,
                hintText: "Masukkan Password",
                icon: Icons.lock_outline,
                obscureText: obscure,
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      obscure = !obscure;
                    });
                  },
                  icon: Icon(
                    obscure
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              CustomButton(text: "Masuk", loading: loading, onPressed: login),
              const SizedBox(height: 20),
              if (!isAdmin)
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Belum punya akun?"),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const RegisterPage(),
                            ),
                          );
                        },
                        child: const Text(
                          "Daftar",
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
