import 'package:flutter/material.dart';

import '../config/app_color.dart';

class CustomButton extends StatelessWidget {
  final String text;

  final VoidCallback onPressed;

  final bool loading;

  final double height;

  final double fontSize;

  const CustomButton({
    super.key,

    required this.text,

    required this.onPressed,

    this.loading = false,

    this.height = 48,

    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,

      height: height,

      child: ElevatedButton(
        onPressed: loading ? null : onPressed,

        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.primary,

          foregroundColor: Colors.white,

          elevation: 0,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),

        child: loading
            ? const SizedBox(
                height: 24,

                width: 24,

                child: CircularProgressIndicator(
                  color: Colors.white,

                  strokeWidth: 2.5,
                ),
              )
            : Text(
                text,

                style: TextStyle(
                  fontWeight: FontWeight.bold,

                  fontSize: fontSize,
                ),
              ),
      ),
    );
  }
}
