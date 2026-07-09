import 'package:flutter/material.dart';

import '../../../config/app_color.dart';
import '../../../config/app_text_style.dart';

class RegisterLeftPanel extends StatelessWidget {
  const RegisterLeftPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final horizontalPadding = screenHeight < 700 ? 24.0 : 55.0;
    final verticalPadding = screenHeight < 700 ? 24.0 : 50.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xffF5F2EE),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(22),
              bottomLeft: Radius.circular(22),
            ),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          child: SizedBox(
            height: constraints.maxHeight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ===========================
                // LOGO
                // ===========================

                Row(
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: AppColor.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.fact_check_rounded,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Text(
                        "CampusCare",
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.logo.copyWith(
                          fontSize: 22,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(
                  height: screenHeight < 700 ? 14 : 20,
                ),

                // ===========================
                // JUDUL
                // ===========================

                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Buat Akun\nMahasiswa",
                      style: AppTextStyle.heading.copyWith(
                        color: AppColor.dark,
                        fontSize: screenHeight < 700 ? 36 : 44,
                      ),
                    ),
                  ),
                ),

                SizedBox(
                  height: screenHeight < 700 ? 10 : 16,
                ),

                // ===========================
                // QUOTE
                // ===========================

                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 4,
                        height: 72,
                        decoration: BoxDecoration(
                          color: AppColor.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Text(
                          "\"Bergabunglah dengan ribuan mahasiswa lainnya untuk mewujudkan kampus yang lebih nyaman melalui CampusCare.\"",
                          style: AppTextStyle.body.copyWith(
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(
                  height: screenHeight < 700 ? 10 : 16,
                ),

                Text(
                  "Daftarkan diri Anda menggunakan identitas resmi kampus. Setelah memiliki akun, Anda dapat mengirim pengaduan fasilitas secara online dan memantau status penanganannya secara langsung.",
                  style: AppTextStyle.subtitle.copyWith(
                    fontSize: screenHeight < 700 ? 13 : 15,
                  ),
                ),

                const Spacer(),

                // ===========================
                // FOOTER
                // ===========================

                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.grey.shade300,
                      child: const Icon(Icons.person, size: 20),
                    ),

                    Transform.translate(
                      offset: const Offset(-8, 0),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.white,
                        child: const Icon(Icons.person, size: 20),
                      ),
                    ),

                    Transform.translate(
                      offset: const Offset(-16, 0),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColor.primary,
                        child: const Icon(
                          Icons.person,
                          size: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "2000+ Mahasiswa",
                            style: AppTextStyle.body.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),

                          Text(
                            "Sudah bergabung",
                            style: AppTextStyle.subtitle.copyWith(
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}