// lib/widgets/rounded_button.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class RoundedButton extends StatelessWidget {
  final String text;               // The text to display on the button
  final VoidCallback onPressed;    // The function to call when the button is pressed
  final double width;              // Optional: Width of the button (default is screen width)
  final double height;             // Optional: Height of the button (default is 50)
  final double borderRadius;
  final Color color;// Optional: Border radius of the button (default is 30)

  // Constructor
  const RoundedButton({
    Key? key,
    required this.text,
    required this.onPressed,
    required this.color,
    this.width = double.infinity,  // default width to fill the screen
    this.height = 50.0,            // default height
    this.borderRadius = 30.0,      // default rounded corner
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,  // Set width of the button
      height: height, // Set height of the button
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color, // Green background color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius), // Rounded corners
          ),
        ),
        child: Text(
          text.tr,
          style: GoogleFonts.poppins(
            color: Colors.white, // White text color
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
