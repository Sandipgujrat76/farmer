import 'package:farmer_app/app/widgets/inactive_button.dart';
import 'package:farmer_app/app/widgets/onboarding_appbar.dart';
import 'package:farmer_app/app/widgets/show_loader.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../data/utils/assets_manager.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../../data/widgets/common_widgets.dart';
import '../controllers/reset_password_controller.dart';

class ResetPasswordView extends GetView<ResetPasswordController> {
  const ResetPasswordView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: OnboardingAppBar(currentStep: 3, appBarText: 'Secure Your Account'.tr),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: 30),

                Text(
                  "set_new_password".tr,
                  style: GoogleFonts.poppins(fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: ColorManager.emailBlack),
                ),
                SizedBox(height: 10),
                Text(
                  "reset_password_instruction".tr,
                  textAlign: TextAlign.left,
                  style: GoogleFonts.lato(fontSize: 14,
                      color: ColorManager.boldBlack,
                      fontWeight: FontWeight.w400),
                ),
                SizedBox(height: 30),

                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 24.0),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      physics: BouncingScrollPhysics(),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        // Center vertically
                        crossAxisAlignment: CrossAxisAlignment.center,
                        // Center horizontally
                        children: [

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24.0),
                            child: buildPasswordField(
                                "enter_new_password".tr,
                                controller.newPassword,
                                controller.newPasswordError,
                                true
                            ),
                          ),
                          SizedBox(height: 4),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24.0),
                            child: buildPasswordField(
                              "confirm_new_password".tr,
                              controller.confirmPassword,
                              controller.confirmPasswordError,
                              false,
                              isConfirm: true,
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24.0,vertical: 30),
                            child: Obx(()=>
                            controller.newPasswordError.value.isEmpty &&
                            controller.confirmPasswordError.value.isEmpty && controller.confirmPassword.value == controller.newPassword.value?
                            RoundedButton(
                              color: ColorManager.primary,
                              text: 'Proceed'.tr,
                              onPressed: () {
                                //Get.to(TickCircle());
                                //controller.validateConfirmPassword();
                                controller.submitPassword(controller.confirmPassword.value);
                              },
                            ):
                            InActiveButton(
                              color: ColorManager.primaryLight,
                              text: 'Proceed'.tr,
                              onPressed: () {},
                            )
                            )
                          ),
                          SizedBox(height: 8),
                        ],
                      ),
                    ),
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

  Widget buildPasswordField(String label, RxString password, RxString errorMessage,bool showStrength, {bool isConfirm = false, bool isOldPassword = false}) {
    final isObscured = true.obs; // Local state for password visibility

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 46,
          child: Obx(() => TextField(
            obscureText: isObscured.value, // Bind obscureText to the state
            decoration: InputDecoration(
              labelText: label,
              // border: OutlineInputBorder(
              //   borderRadius: BorderRadius.circular(12.0),
              // ),
              prefixIcon: Icon(Icons.lock_open, size: 18,color: ColorManager.primary,),
              suffixIcon: IconButton(
                icon: Icon(
                  isObscured.value ? Icons.visibility_off : Icons.visibility,
                  size: 18,
                  color: ColorManager.primary,
                ),
                onPressed: () {
                  isObscured.toggle(); // Toggle password visibility
                },
              ),
              labelStyle: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: ColorManager.primary),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: ColorManager.primary),
              ),
            ),
            onChanged: (value) {
              // if (isConfirm) {
              //   controller.confirmPassword.value = value;
              //   controller.validateConfirmPassword();
              // } else {
              //   controller.validatePassword(value, password, errorMessage, isOldPassword: isOldPassword);
              // }

              if (isConfirm) {
                controller.confirmPassword.value = value;
                controller.validateConfirmPassword();
              } else {
                controller.validatePassword(value, password, errorMessage, isOldPassword: isOldPassword);
                controller.validatePasswordRules(value); // <-- Add this
              }
            },
          )),
        ),
        // SizedBox(height: 5),
        // showStrength==true?Obx(() => Text(
        //   errorMessage.value,
        //   style: TextStyle(color: ColorManager.error, fontSize: 12),
        // )):SizedBox(height: 10,),
        SizedBox(height: 4),
        if (showStrength) Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => _buildRule("minimum_8_characters".tr, controller.hasMinLength.value)),
            Obx(() => _buildRule("at_least_1_uppercase".tr, controller.hasUpperCase.value)),
            Obx(() => _buildRule("at_least_1_lowercase".tr, controller.hasLowerCase.value)),
            Obx(() => _buildRule("at_least_1_special".tr, controller.hasSpecialChar.value)),
            Obx(() => _buildRule("at_least_1_number".tr, controller.hasNumber.value)),
          ],
        ),
        SizedBox(height: 4),
        // if (!isConfirm) Obx(() => _buildPasswordStrengthIndicator(
        //   isOldPassword ? controller.oldPasswordStrength.value : controller.newPasswordStrength.value,
        // )),
      ],
    );
  }

  Widget _buildRule(String text, bool isValid) {
    return Row(
      children: [
        Icon(
          isValid ? Icons.check_circle : Icons.cancel,
          color: isValid ? Colors.green : Colors.red,
          size: 16,
        ),
        SizedBox(width: 6),
        Text(
          text,
          style: TextStyle(
            color: isValid ? Colors.green : Colors.black54,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

}