import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/utils/color_manager.dart';

class CustomAppBarWithNoIcons extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final Widget? action;

  const CustomAppBarWithNoIcons({
    Key? key,
    required this.title,
    this.showBack = true,
    this.action,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: ColorManager.accent,
      elevation: 1,
      centerTitle: true,
      title: Text(
        title,
        style: GoogleFonts.poppins(
          color: Colors.black,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
      leading: showBack
          ? IconButton(
        icon: Icon(Icons.arrow_back_ios_new_rounded, color: ColorManager.primary, size: 20),
        onPressed: () => Get.back(),
      )
          : null,
      actions: action != null ? [action!] : null,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}
