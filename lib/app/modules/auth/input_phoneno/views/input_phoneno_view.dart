import 'package:farmer_app/app/widgets/onboarding_appbar.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../data/utils/assets_manager.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../../data/widgets/common_widgets.dart';
import '../../../../widgets/show_loader.dart';
import '../controllers/input_phoneno_controller.dart';

class InputPhonenoView extends GetView<InputPhonenoController> {
  const InputPhonenoView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: OnboardingAppBar(currentStep: 8, appBarText: 'almost_there'.tr),
      body:Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header Section
                  Column(
                    children: [
                      //const SizedBox(height: 40),
                      // Align(
                      //   alignment: Alignment.centerLeft,
                      //   child: IconButton(
                      //     icon: Icon(Icons.arrow_back_ios, size: 24, color: ColorManager.boldBlack),
                      //     onPressed: () => Get.back(),
                      //   ),
                      // ),
                      //const SizedBox(height: 20),
                      Hero(
                        tag: 'app_logo',
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30),bottomRight: Radius.circular(30)),
                          child: Image.asset(
                            AssetsManager.input_number,
                            width: Get.width,
                            height: 220,
                            //color: ColorManager.accent,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Text(
                      //   "Let's get started!".tr,
                      //   style: GoogleFonts.nunitoSans(
                      //     fontSize: 24,
                      //     fontWeight: FontWeight.w800,
                      //     color: Theme.of(context).textTheme.bodyLarge?.color,
                      //   ),
                      // ),
                      // const SizedBox(height: 8),
                      Text(
                        'please_enter_mobile'.tr,
                        style: GoogleFonts.nunitoSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Theme.of(context).textTheme.bodyMedium?.color,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),

                  // Form Section
                  Padding(
                    padding: const EdgeInsets.only(top: 40, bottom: 20,left: 24,right: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Phone Number Field
                        Text(
                          'mobile_number'.tr,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Theme.of(context).textTheme.bodyMedium?.color,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Obx(()=>TextField(
                              controller: controller.phoneController,
                              keyboardType: TextInputType.number,
                              maxLength: 10,
                              decoration: InputDecoration(
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.only(left: 16, right: 8),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [

                                      Icon(
                                        Icons.phone_iphone,
                                        color: Theme.of(context).brightness == Brightness.dark
                                            ? Colors.white70
                                            : ColorManager.primary,
                                      ),
                                      Text(
                                        '+91 ',
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Theme.of(context).brightness == Brightness.dark
                                              ? Colors.white
                                              : Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                hintText: 'enter_10_digit_mobile'.tr,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                fillColor: Theme.of(context).brightness == Brightness.dark
                                    ? Colors.grey[800]!
                                    : Colors.white,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 14,
                                ),
                                errorText: controller.isValid.value || controller.phoneController.text.isEmpty
                                    ? null
                                    : 'enter_valid_mobile'.tr,
                              ),
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : Colors.black,
                              ),
                              onChanged: controller.validatePhone,
                              cursorColor: ColorManager.primary,
                            ))
                        ),
                        const SizedBox(height: 10),

                        // Proceed Button
                        Obx(() => ElevatedButton(
                          onPressed: controller.isValid.value && controller.phoneController.text.isNotEmpty
                              ? () {
                            if (controller.phoneController.text.isNotEmpty) {
                              controller.submitPhone(controller.phoneController.text,true);
                            }
                          }
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: controller.isValid.value && controller.phoneController.text.isNotEmpty
                                ? ColorManager.primary
                                : ColorManager.lightBlack,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            'Proceed'.tr,
                            style: GoogleFonts.nunitoSans(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ))

                      ],
                    ),
                  ),

                  // Footer Section


                ],
              ),
            ),
          ),
          ShowLoader(isLoading: controller.isLoading),
        ],
      )
    );
  }
}
