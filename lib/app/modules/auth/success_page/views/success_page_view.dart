import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../res_done/res_done.dart';
import '../controllers/success_page_controller.dart';

class SuccessPageView extends GetView<SuccessPageController> {
  const SuccessPageView({super.key});
  @override
  Widget build(BuildContext context) {
    String title='';
    var args = Get.arguments;
    if (args != null) {
      title = args['coming_from'] ?? '';
      debugPrint('titleValue: $title');
    }
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animated Check Icon
          Center(
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green.withOpacity(0.2),
              ),
              child: Center(
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.green.withOpacity(0.4),
                  ),
                  child: Center(
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.green,
                      ),
                      child: Icon(Icons.check, color: Colors.white, size: 40),
                    ),
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 20),

          // Success Text
          Text(
            "Success",
            style: GoogleFonts.nunitoSans(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          SizedBox(height: 8),

          // Subtitle
          Text(
            "Your identity has been verified successfully",
            style: GoogleFonts.nunitoSans(
              fontSize: 14,
              color: Colors.black54,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 40),

          // Continue Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: ElevatedButton(
              onPressed: () {
                if(title=='reset'){
                  Get.toNamed('/auth_services');
                }else  if(title=='aadhar_otp'){
                  Get.toNamed('/verify-pan');
                }else  if(title=='bank_page'){
                  Get.toNamed('/add-email');
                }else  if(title=='phone_otp'){
                  Get.to(TickCircle());
                }else  if(title=='email_otp'){
                  Get.toNamed('/reset-password');
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                minimumSize: Size(double.infinity, 45),
              ),
              child: Text(
                "Continue",
                style: GoogleFonts.nunitoSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
