import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../../data/utils/crud_manager.dart';
import '../../../../data/widgets/common_widgets.dart';
import '../../../../routes/app_pages.dart';
import '../../../../widgets/inactive_button.dart';
import '../../../../widgets/onboarding_appbar.dart';
import '../../../../widgets/show_loader.dart';
import '../controllers/add_email_controller.dart';

class AddEmailView extends GetView<AddEmailController> {
  const AddEmailView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: OnboardingAppBar(currentStep: 0,appBarText: "Let's Get Started".tr,),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16.0,right: 16,top: 16,bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: 50),
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Welcome Message
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Text(
                          'Enter your Email Address'.tr,
                          style: GoogleFonts.nunitoSans(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      SizedBox(height: 4),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Text(
                          'This will be used as your UserID for your account creation'.tr,
                          style: GoogleFonts.nunitoSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: SizedBox(
                          //height: 46.0,
                          child: Obx(() => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextField(
                                onChanged: (value) => controller.validateEmail(value),
                                decoration: InputDecoration(
                                  labelText: 'Email Address'.tr,
                                  prefixIcon: Icon(Icons.email_outlined, size: 18),
                                  suffixIcon: controller.email.value.isEmpty
                                      ? null
                                      : controller.isEmailValid
                                      ? Icon(Icons.check_circle, size: 18, color: ColorManager.primary)
                                      : Icon(Icons.cancel, size: 18, color: ColorManager.error),
                                  labelStyle: GoogleFonts.poppins(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    color: ColorManager.boldBlack,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: controller.isEmailValid ? Colors.green : Colors.red,
                                    ),
                                  ),
                                  filled: true,
                                  fillColor: Theme.of(context).brightness == Brightness.dark
                                      ? ColorManager.primary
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
                              ),
                              if (controller.emailError.value.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 4.0, left: 8.0),
                                  child: Text(
                                    controller.emailError.value,
                                    style: TextStyle(color: ColorManager.error, fontSize: 10),
                                  ),
                                ),
                            ],
                          ))
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 24,left: 8,right: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Obx(() => Checkbox(
                              value: controller.acceptTerms.value,
                              onChanged: (value) async {
                                controller.acceptTerms.value = value ?? false;
                                var terms=controller.acceptTerms.value?"Yes":"No";
                                await CrudManager.saveTerms('$terms');
                              },
                              activeColor: ColorManager.primary,
                              checkColor: ColorManager.background,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            )),
                            const SizedBox(width: 2),
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'By continuing, you confirm that you agree to AMTPL '.tr,
                                      style: GoogleFonts.nunitoSans(
                                        fontSize: 12,
                                        color: Theme.of(context).textTheme.bodyMedium?.color,
                                      ),
                                    ),
                                    TextSpan(
                                      text: 'Terms of Use'.tr,
                                      style: GoogleFonts.nunitoSans(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: ColorManager.orange,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        // ..onTap = () => Get.to(InAppBrowserPage(title:"Terms & Conditions".tr, url: 'https://grains.global/terms-and-conditions')),
                                    ),
                                    TextSpan(
                                      text: ' and '.tr,
                                      style: GoogleFonts.nunitoSans(
                                        fontSize: 12,
                                        color: Theme.of(context).textTheme.bodyMedium?.color,
                                      ),
                                    ),
                                    TextSpan(
                                      text: 'Privacy Policy'.tr,
                                      style: GoogleFonts.nunitoSans(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: ColorManager.orange,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        // ..onTap = () => Get.to(InAppBrowserPage(title:"Privacy Policy".tr, url: 'https://grains.global/privacy-policy')),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      SizedBox(height: 30),
                      Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: Obx(()=>controller.acceptTerms.value &&controller.isEmailValid? RoundedButton(
                            color: ColorManager.primary,
                            text: 'Proceed'.tr,
                            onPressed: () {
                              final controller = Get.find<AddEmailController>();
                              Get.find<AddEmailController>().submitEmail(controller.email.value,true);
                            },
                          ):InActiveButton(
                            color: ColorManager.grey,
                            text: 'Proceed'.tr,
                            onPressed: () {
                            },
                          ))
                      ),
                      // Padding(
                      //   padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      //   child: RoundedButton(
                      //     color: ColorManager.primary,
                      //     text: 'Proceed',
                      //     onPressed: () {
                      //       Get.find<AddEmailController>().submitEmail(controller.email.value);
                      //     },
                      //   ),
                      // ),

                      SizedBox(height: 10),
                      Center(
                        child: TextButton(
                            onPressed: () {
                              Get.offAllNamed(Routes.LOGIN);
                            },
                            child: RichText(
                              text: TextSpan(
                                text: "Already have an account? ".tr,
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 11,
                                  color: ColorManager.boldBlack,
                                ),
                                children: [
                                  TextSpan(
                                    text: "Login Now".tr,
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold, // Makes it bold
                                      fontSize: 11,
                                      color: ColorManager.boldBlack,
                                    ),
                                  ),
                                ],
                              ),
                            )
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
