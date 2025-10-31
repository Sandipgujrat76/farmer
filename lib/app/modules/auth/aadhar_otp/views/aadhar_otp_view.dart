import 'package:farmer_app/app/widgets/show_loader.dart';
import 'package:flutter/material.dart';

import 'package:flutter/services.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../data/utils/assets_manager.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../../data/widgets/common_widgets.dart';

import '../controllers/aadhar_otp_controller.dart';

class AadharOtpView extends GetView<AadharOtpController> {
  const AadharOtpView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        InkWell(
                            onTap: (){
                              Get.back();
                            },
                            child: Icon(Icons.arrow_back_ios,size: 24,color: ColorManager.boldBlack,)),

                        SizedBox(height: 10),
                        Image.asset(
                          AssetsManager.app_log,
                          width: 114,
                          height: 67,
                        ),
                      ],
                    ),

                    Align(
                      alignment: Alignment.topRight,
                      child: DropdownButton<String>(
                        value: 'EN',
                        icon: Icon(Icons.arrow_drop_down),
                        onChanged: (String? newValue) {},
                        underline: SizedBox(),
                        items: <String>['EN', 'FR', 'ES']
                            .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(
                              value,
                              style: GoogleFonts.nunitoSans(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),

                Text(
                  "Enter OTP".tr,
                  style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600,color: ColorManager.emailBlack),
                ),
                SizedBox(height: 10),
                Text(
                  "We sent a 6-digit code to your phone number".tr,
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
                                      text: "The code will expire in ".tr,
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
                                    child: RoundedButton(
                                      color: ColorManager.primary,
                                      text: 'Verify Code'.tr,
                                      onPressed: () {
                                        controller.submitAadharOTP(int.parse(controller.fullOtp));
                                      },
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Haven’t got the code yet?".tr,
                                        style: GoogleFonts.lato(fontSize: 14, color: Colors.grey,fontWeight: FontWeight.w600),
                                      ),
                                      SizedBox(height: 5),
                                      Obx(() => TextButton(
                                        onPressed: controller.secondsRemaining.value > 0
                                            ? null // Disable the button when timer is running
                                            : () async {
                                          controller.onResendOTPPressed();
                                          controller.startResendTimer();
                                        },
                                        style: TextButton.styleFrom(
                                          foregroundColor: controller.secondsRemaining.value > 0
                                              ? Colors.grey // Inactive color
                                              : ColorManager.primary, // Active color
                                        ),
                                        child: Text(
                                          controller.secondsRemaining.value > 0
                                              ? 'Resend in ${controller.formattedTime}'.tr
                                              : 'Resend Code'.tr,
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
