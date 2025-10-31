import 'package:farmer_app/app/widgets/onboarding_appbar.dart';
import 'package:farmer_app/app/widgets/show_loader.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../data/utils/assets_manager.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../../data/widgets/common_widgets.dart';
import '../../../../widgets/inactive_button.dart';
import '../controllers/verify_pan_controller.dart';

class VerifyPanView extends GetView<VerifyPanController> {
  const VerifyPanView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: OnboardingAppBar(currentStep: 7, appBarText: 'verify_pan'.tr),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(0.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Uncomment if you want to show this heading
                // Center(
                //   child: Text(
                //     "final_stage".tr,
                //     style: GoogleFonts.poppins(
                //         fontSize: 20,
                //         fontWeight: FontWeight.w700,
                //         color: ColorManager.primary),
                //   ),
                // ),

                SizedBox(height: 50),
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0, left: 16, right: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Text(
                          "enter_pan_number".tr,
                          style: GoogleFonts.nunitoSans(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).brightness == Brightness.dark
                                ? Colors.white
                                : ColorManager.boldBlack,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: SizedBox(
                          height: 46.0,
                          child: Obx(() {
                            final isValid = controller.isPanValid.value;

                            return TextField(
                              controller: controller.panController,
                              textCapitalization: TextCapitalization.characters,
                              decoration: InputDecoration(
                                labelText: 'pan_number'.tr,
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
                              onChanged: (value) {
                                final upperValue = value.toUpperCase();

                                if (controller.panController.text != upperValue) {
                                  controller.panController.value = TextEditingValue(
                                    text: upperValue,
                                    selection: TextSelection.collapsed(offset: upperValue.length),
                                  );
                                }

                                controller.validatePan(upperValue);
                              },
                            );
                          }),
                        ),
                      ),
                      SizedBox(height: 50),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Obx(() => controller.isPanValid.value
                            ? RoundedButton(
                          color: ColorManager.primary,
                          text: 'verify_pan'.tr,
                          onPressed: () {
                            controller.submitPan(controller.panController.text, true);
                          },
                        )
                            : InActiveButton(
                          text: 'verify_pan'.tr,
                          onPressed: () {},
                          color: Colors.grey,
                        )),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ShowLoader(isLoading: controller.isLoading)
        ],
      ),
    );
  }
}
