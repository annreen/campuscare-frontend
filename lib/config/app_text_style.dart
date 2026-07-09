import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_color.dart';

class AppTextStyle {
  static TextStyle logo = GoogleFonts.plusJakartaSans(
    fontSize: 30,
    fontWeight: FontWeight.w800,
    color: AppColor.dark,
  );

  static TextStyle heading = GoogleFonts.plusJakartaSans(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: AppColor.dark,
    height: 1.15,
  );

  static TextStyle title = GoogleFonts.plusJakartaSans(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: AppColor.dark,
  );

  static TextStyle subtitle = GoogleFonts.plusJakartaSans(
    fontSize: 17,
    color: AppColor.grey,
    height: 1.7,
  );

  static TextStyle body = GoogleFonts.plusJakartaSans(
    fontSize: 16,
    color: AppColor.dark,
    height: 1.6,
  );

  static TextStyle label = GoogleFonts.plusJakartaSans(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: 1,
    color: AppColor.dark,
  );

  static TextStyle button = GoogleFonts.plusJakartaSans(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );
}
