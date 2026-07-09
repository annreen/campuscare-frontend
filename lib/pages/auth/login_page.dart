import 'package:flutter/material.dart';

import 'widgets/login_left_panel.dart';
import 'widgets/login_right_panel.dart';
import '../../config/app_color.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1400, maxHeight: 820),

          margin: const EdgeInsets.all(40),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.04),
                blurRadius: 40,
                spreadRadius: 2,
                offset: const Offset(0, 15),
              ),
            ],
          ),

          child: const Row(
            children: [
              Expanded(flex: 5, child: LoginLeftPanel()),

              Expanded(flex: 6, child: LoginRightPanel()),
            ],
          ),
        ),
      ),
    );
  }
}
