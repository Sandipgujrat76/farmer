import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/utils/color_manager.dart';

class TickCircle extends StatefulWidget {

  @override
  State<TickCircle> createState() => _TickCircleState();
}

class _TickCircleState extends State<TickCircle> {
  double _scale = 0.0;
  double _opacity = 0.0;
  late String message;
  late String redirectTo;
  @override
  void initState() {
    super.initState();
    final args = Get.arguments ?? {};
    message = args['message'] ?? 'You are now successfully onboarded';
    redirectTo = args['redirect_to'] ?? '/home';

    Future.delayed(Duration(milliseconds: 300), () {
      setState(() {
        _scale = 1.0; // Scale up to normal size
        _opacity = 1.0; // Make it fully visible
      });
    });

    Future.delayed(Duration(seconds: 3), () {
      Get.offAllNamed(redirectTo);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: Duration(seconds: 3), // Animation duration
              curve: Curves.easeOutBack, // Smooth animation
              width: 98,
              height: 98,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.shade100, // Background color
                border: Border.all(
                  color: ColorManager.primary, // Replace with ColorManager.primary
                  width: 2, // Border width
                ),
              ),
              child: AnimatedOpacity(
                duration: Duration(seconds: 3),
                opacity: _opacity,
                child: AnimatedScale(
                  duration: Duration(seconds: 3),
                  scale: _scale,
                  curve: Curves.easeOutBack,
                  child: Icon(
                    Icons.check,
                    color: ColorManager.primary, // Replace with ColorManager.primary
                    size: 48, // Adjust icon size as needed
                  ),
                ),
              ),
            ),
            SizedBox(height: 16,),
            Text(
              "$message".tr,
              style: GoogleFonts.poppins(fontSize: 16,
                fontWeight: FontWeight.w600,
                color: ColorManager.primaryDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
