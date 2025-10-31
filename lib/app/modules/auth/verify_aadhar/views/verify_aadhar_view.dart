import 'package:farmer_app/app/widgets/show_loader.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../data/utils/assets_manager.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../../data/widgets/common_widgets.dart';
import '../../../../widgets/onboarding_appbar.dart';
import '../controllers/verify_aadhar_controller.dart';

class VerifyAadharView extends GetView<VerifyAadharController> {
  const VerifyAadharView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: OnboardingAppBar(currentStep: 5,appBarText: "link_your_aadhar".tr),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(0.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Hero(
                  tag: 'app_logo',
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30),bottomRight: Radius.circular(30)),
                    child: Image.asset(
                      AssetsManager.aadhar,
                      width: Get.width,
                      height: 170,
                      //color: ColorManager.accent,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center, // Center vertically
                    crossAxisAlignment: CrossAxisAlignment.start, // Center horizontally
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Text(
                          "enter_your_aadhar_number".tr,
                          style: GoogleFonts.nunitoSans(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(height: 10,),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: SizedBox(
                            height: 46.0,
                            child: Obx(() {
                              final isValid = controller.isAadharValid.value;

                              return TextField(
                                controller: controller.aadharController,
                                focusNode: controller.focusNode,
                                keyboardType: TextInputType.number,
                                maxLength: 14, // includes spaces
                                decoration: InputDecoration(
                                  labelText: "aadhar_number".tr,
                                  counterText: '', // hides character counter
                                  suffixIcon: Icon(
                                    isValid ? Icons.check_circle : Icons.cancel,
                                    size: 18,
                                    color: isValid ? ColorManager.primary : ColorManager.error,
                                  ),
                                  labelStyle: GoogleFonts.poppins(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    color: Theme.of(context).brightness == Brightness.dark
                                        ? Colors.white
                                        : ColorManager.boldBlack,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: Theme.of(context).brightness == Brightness.dark
                                          ? ColorManager.primary
                                          : ColorManager.boldBlack,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(color: ColorManager.primary),
                                  ),
                                  filled: true,
                                  fillColor: Theme.of(context).brightness == Brightness.dark
                                      ? ColorManager.primaryDark
                                      : Colors.white,
                                ),
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Theme.of(context).brightness == Brightness.dark
                                      ? Colors.white
                                      : ColorManager.boldBlack,
                                ),
                                cursorColor: ColorManager.primary,
                              );
                            })
                        ),
                      ),
                      SizedBox(height: 50),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: RoundedButton(
                          color: ColorManager.primary,
                          text: "verify_aadhar".tr,
                          onPressed: (){
                            //Get.toNamed('/aadhar-otp');
                            controller.submitAadhar(controller.aadharController.text.trim(),true);
                          },
                          //onPressed: () => controller.scanQRCode(),
                        ),
                      ),

                    ],
                  ),
                ),
              ],
            ),
          ),
          ShowLoader(isLoading: controller.isLoading)
        ],
      )
    );
  }
}
