import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/utils/color_manager.dart';

class InActiveButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double width;
  final double height;
  final double borderRadius;
  final Color color;

  const InActiveButton({
    Key? key,
    required this.text,
    required this.onPressed,
    required this.color,
    this.width = double.infinity,
    this.height = 50.0,
    this.borderRadius = 30.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: ColorManager.primary.withOpacity(0.2),
          gradient: LinearGradient(
            colors: [
              ColorManager.primary.withOpacity(0.6),
              ColorManager.primaryDark.withOpacity(0.9),
            ],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
          borderRadius: BorderRadius.circular(borderRadius),
          // boxShadow: [
          //   BoxShadow(
          //     color: Colors.black.withOpacity(0.25),
          //     offset: Offset(0, 8),
          //     blurRadius: 10,
          //     spreadRadius: 1,
          //   ),
          // ],
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}