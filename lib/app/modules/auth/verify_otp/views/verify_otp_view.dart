import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../data/utils/assets_manager.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../../data/utils/crud_manager.dart';
import '../../../../data/widgets/common_widgets.dart';
import '../../../../widgets/inactive_button.dart';
import '../../../../widgets/onboarding_appbar.dart';
import '../../../../widgets/show_loader.dart';
import '../controllers/verify_otp_controller.dart';

class VerifyOtpView extends GetView<VerifyOtpController> {
  const VerifyOtpView({super.key});
  @override
  Widget build(BuildContext context) {
    String mobile_number='';
    var args = Get.arguments;
    if (args != null) {
      mobile_number = args['mobile_number'] ?? '';
      controller.phoneNo.value='$mobile_number';
      debugPrint('titleValue: $mobile_number');
      debugPrint('titleValue: $mobile_number');
    }
    return Scaffold(
        backgroundColor: ColorManager.background,
        appBar: OnboardingAppBar(currentStep: 9,appBarText: "final_stage".tr),
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30),
                  Text(
                    "enter_otp".tr,
                    style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600,color: ColorManager.emailBlack),
                  ),
                  SizedBox(height: 10),
                  Text("${"otp_sent_to".tr} ${CrudManager.maskPhone(mobile_number)}",
                    textAlign: TextAlign.left,
                    style: GoogleFonts.lato(fontSize: 14, color: ColorManager.boldBlack,fontWeight: FontWeight.w400),
                  ),
                  //SizedBox(height: 30),

                  Expanded(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(6, (index) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 6),
                                  child: SizedBox(
                                    width: 42,
                                    height: 42,
                                    child: RawKeyboardListener(
                                      focusNode: FocusNode(),
                                      onKey: (event) {
                                        if (event is RawKeyDownEvent &&
                                            event.logicalKey == LogicalKeyboardKey.backspace) {
                                          controller.handleBackspace(index);
                                        }
                                      },
                                      child: Obx(() => TextFormField(
                                        controller: controller.otpControllers[index],
                                        focusNode: controller.focusNodes[index],
                                        textAlign: TextAlign.center,
                                        maxLength: 1,
                                        keyboardType: TextInputType.number,
                                        style: const TextStyle(
                                            fontSize: 14, fontWeight: FontWeight.w600),
                                        decoration: InputDecoration(
                                          counterText: "",
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(10),
                                            borderSide: BorderSide(
                                              color: controller.otpFilled.value
                                                  ? ColorManager.primaryDark
                                                  : ColorManager.l_grey,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(10),
                                            borderSide: BorderSide(
                                              color: controller.otpFilled.value
                                                  ? ColorManager.primaryDark
                                                  : ColorManager.l_grey,
                                            ),
                                          ),
                                        ),
                                        inputFormatters: [
                                          FilteringTextInputFormatter.digitsOnly
                                        ],
                                        onChanged: (value) =>
                                            controller.updateOtp(index, value, context),
                                      )),
                                    ),
                                  ),
                                );
                              }),
                            ),


                            SizedBox(height: 10),
                            Obx(() => Align(
                                alignment: Alignment.center,
                                child: RichText(
                                  text: TextSpan(
                                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: ColorManager.boldBlack),
                                    children: [
                                      TextSpan(
                                        text: "otp_expire_message".tr,
                                        style: TextStyle(fontWeight: FontWeight.w400), // Normal text
                                      ),
                                      TextSpan(
                                        text: controller.formattedTime,
                                        style: TextStyle(fontWeight: FontWeight.bold), // Bold timer
                                      ),
                                    ],
                                  ),)
                            )),
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 24.0,top: 24),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center, // Center vertically
                                  crossAxisAlignment: CrossAxisAlignment.center, // Center horizontally
                                  children: [
                                    SizedBox(height: 10),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                                      child: Obx(()=>
                                      controller.otpFilled.value? RoundedButton(
                                        color: ColorManager.primary,
                                        text: 'verify'.tr,
                                        onPressed: () {
                                          debugPrint("OTP: ${controller.fullOtp}");
                                          //controller.stopTimer();
                                          controller.submitPhoneOTP(controller.fullOtp);
                                        },
                                      ):InActiveButton(
                                        color: ColorManager.primary,
                                        text: 'verify'.tr,
                                        onPressed: () {
                                        },
                                      )
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "code_not_received".tr,
                                          style: GoogleFonts.lato(fontSize: 14, color: Colors.grey,fontWeight: FontWeight.w600),
                                        ),
                                        SizedBox(height: 5),
                                        Obx(() => TextButton(
                                          onPressed: controller.secondsRemaining.value > 0
                                              ? null // Disable the button when timer is running
                                              : () async {
                                            controller.onResendEmailPressed();
                                            controller.startResendTimer();
                                          },
                                          style: TextButton.styleFrom(
                                            foregroundColor: controller.secondsRemaining.value > 0
                                                ? Colors.grey // Inactive color
                                                : ColorManager.primary, // Active color
                                          ),
                                          child: Text(
                                            controller.secondsRemaining.value > 0
                                                ? 'resend_in'.tr + ' ${controller.formattedTime}' : 'resend_code'.tr,
                                            style: GoogleFonts.nunitoSans(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              decoration: controller.secondsRemaining.value > 0
                                                  ? TextDecoration.none
                                                  : TextDecoration.underline,
                                            ),
                                          ),
                                        ))
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ))
                ],
              ),
            ),
            ShowLoader(isLoading: controller.isLoading)
          ],
        )
    );
  }
}
