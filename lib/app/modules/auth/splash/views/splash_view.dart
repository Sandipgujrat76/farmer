import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../data/utils/assets_manager.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../../data/utils/stage_navigator.dart';
import '../../../../routes/app_pages.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {

  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: SafeArea(
        child: Stack(
          children: [
            // PageView
            PageView.builder(
              controller: controller.pageController,
              onPageChanged: controller.onPageChanged,
              itemCount: controller.imagePaths.length,
              itemBuilder: (BuildContext context, int index) {
                return GestureDetector(
                  onTapDown: (_) {
                    controller.timer?.cancel(); // Pause on tap down
                  },
                  onTapUp: (_) {
                    controller.startAutoSlide(); // Resume on tap up
                  },
                  onTapCancel: () {
                    controller.startAutoSlide(); // Resume if tap canceled
                  },
                  onLongPressStart: (_) {
                    controller.timer?.cancel(); // Pause on long press
                  },
                  onLongPressEnd: (_) {
                    controller.startAutoSlide(); // Resume on long press release
                  },
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        controller.imagePaths[index],
                        fit: BoxFit.cover,
                      ),
                      Container(
                        margin: const EdgeInsets.only(bottom: 100, left: 16,right: 16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Flexible(
                              child: Text(
                                controller.heading[index],
                                style: GoogleFonts.nunitoSans(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  shadows: const [
                                    Shadow(
                                      color: Colors.black,
                                      blurRadius: 5,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Flexible(
                              child: Text(
                                controller.texts[index],
                                style: GoogleFonts.nunitoSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: ColorManager.background,
                                  shadows: const [
                                    Shadow(
                                      color: ColorManager.l_grey,
                                      blurRadius: 5,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            // Progress Indicator
            Positioned(
              top: 20,
              left: 0,
              right: 0,
              child: Obx(() {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(controller.imagePaths.length, (index) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: LinearProgressIndicator(
                          value: controller.progressList[index],
                          backgroundColor: Colors.grey[600],
                          color: Colors.white,
                          minHeight: 2,
                        ),
                      ),
                    );
                  }),
                );
              }),
            ),

            // Button
            Positioned(
              bottom: 30,
              left: 20,
              right: 20,
              child: ElevatedButton(
                onPressed: () {
                  controller.timer?.cancel(); // Pause auto-slide on button press
                  if (controller.currentPage.value <
                      controller.imagePaths.length - 1) {
                    controller.currentPage.value++;
                    controller.pageController.animateToPage(
                      controller.currentPage.value,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                    controller.startAutoSlide(); // Restart timer
                  } else {
                    if (controller.userToken.value.isNotEmpty) {
                      //Get.offAllNamed(Routes.VERIFY_AADHAR);
                      if(controller.userStage.isNotEmpty && int.parse(controller.userStage.value)>=9){
                        Get.offAllNamed(Routes.HOME);
                      }else{
                        StageNavigator.navigateBasedOnStage(1, comingFrom: 'login');
                      }

                    } else {
                      if(controller.userLanguage.value.isNotEmpty){
                        Get.offAllNamed(Routes.ADD_EMAIL);
                      }else
                      Get.offAllNamed(Routes.LANGUAGE);
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  backgroundColor: ColorManager.primary,
                  elevation: 5,
                ),
                child: Obx(() => Text(
                  controller.currentPage.value == controller.imagePaths.length - 1
                      ? 'Get Started'
                      : 'Next',
                  style: GoogleFonts.nunitoSans(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
