import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/utils/color_manager.dart';

class CustomSnackbar {
  static void showSuccess(String title, String message) {
    Get.snackbar(
      '',
      '',
      titleText: Text(
        title,
        style: GoogleFonts.notoSans(
          color: ColorManager.background,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
      messageText: Text(
        message,
        style: GoogleFonts.notoSans(
          color: ColorManager.background,
          fontSize: 14,
        ),
      ),
      backgroundColor: ColorManager.primary,
      borderRadius: 12,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      snackPosition: SnackPosition.TOP,
      icon: Icon(Icons.check_circle, color: ColorManager.background, size: 28),
      duration: Duration(seconds: 5),
      animationDuration: Duration(milliseconds: 500),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOutBack,
    );
  }
  static void showError(String title, String message) {
    Get.snackbar(
      '',
      '',
      titleText: Text(
        title,
        style: GoogleFonts.notoSans(
          color: ColorManager.background,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
      messageText: Text(
        message,
        style: GoogleFonts.notoSans(
          color: ColorManager.background,
          fontSize: 14,
        ),
      ),
      backgroundColor: ColorManager.error,
      borderRadius: 12,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      snackPosition: SnackPosition.TOP,
      icon: Icon(Icons.close, color: ColorManager.background, size: 28),
      duration: Duration(seconds: 5),
      animationDuration: Duration(milliseconds: 500),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOutBack,
    );
  }
}
