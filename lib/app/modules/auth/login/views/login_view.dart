import 'package:farmer_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../../data/widgets/common_widgets.dart';
import '../../../../widgets/customappbar_with_no_icon.dart';
import '../../../../widgets/inactive_button.dart';
import '../../../../widgets/show_loader.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: CustomAppBarWithNoIcons(title: '',showBack: true,),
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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'login'.tr,
                          style: GoogleFonts.notoSans(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).textTheme.bodyLarge?.color,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'enter_credentials'.tr,
                          style: GoogleFonts.notoSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: Theme.of(context).textTheme.bodyMedium?.color,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 50),
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center, // Center vertically
                    crossAxisAlignment: CrossAxisAlignment.center, // Center horizontally
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Obx(() => SizedBox(
                          //height: 47.0, // Increased height to make space for error text
                          child: TextField(
                            controller: controller.emailController,
                            decoration: InputDecoration(
                              labelText: 'email_address'.tr,
                              prefixIcon: Icon(
                                Icons.email_outlined,
                                size: 18,
                                color: controller.emailError.value.isEmpty
                                    ? Theme.of(context).iconTheme.color
                                    : ColorManager.error,
                              ),
                              suffixIcon: controller.emailError.value.isEmpty &&
                                  controller.email.value.isNotEmpty
                                  ? Icon(Icons.check_circle, size: 18, color: ColorManager.primary)
                                  : null,
                              labelStyle: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: Theme.of(context).textTheme.bodyLarge?.color,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: Theme.of(context).dividerColor),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: ColorManager.primary),
                              ),
                              errorText: controller.emailError.value.isEmpty
                                  ? null
                                  : controller.emailError.value,
                              errorStyle:
                              GoogleFonts.poppins(fontSize: 10, color: ColorManager.error),
                            ),
                            cursorColor: ColorManager.primary,
                            onChanged: (value) => controller.validateEmail(value),
                          ),

                        )),
                      ),

                      SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Obx(() => SizedBox(
                          //height: 47,
                          child: TextField(
                            obscureText: controller.obscurePassword.value,
                            controller: controller.passwordController,
                            decoration: InputDecoration(
                              labelText: 'password'.tr,
                              prefixIcon: Icon(
                                Icons.lock_open,
                                size: 18,
                                color: Theme.of(context).iconTheme.color,
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  controller.obscurePassword.value
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  size: 18,
                                  color: controller.password.value.isNotEmpty
                                      ? ColorManager.primary
                                      : Theme.of(context).iconTheme.color?.withOpacity(0.6),
                                ),
                                onPressed: controller.togglePasswordVisibility,
                              ),
                              labelStyle: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: Theme.of(context).textTheme.bodyLarge?.color,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: Theme.of(context).dividerColor),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(color: ColorManager.primary),
                              ),
                            ),
                            cursorColor: ColorManager.primary,
                            onChanged: (value) => controller.password.value = value,
                          ),
                        )),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              Get.toNamed('/forget-password');
                            },
                            child: Text(
                              'forgot_password'.tr,
                              style: GoogleFonts.lato(
                                fontWeight: FontWeight.w700,
                                fontSize: 10,
                                color: ColorManager.boldBlack,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Obx(() {
                        final isEnabled = controller.isFormValid;

                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child:isEnabled ?  RoundedButton(
                            color: isEnabled ? ColorManager.primary : Colors.grey.shade400,
                            text: 'login'.tr,
                            onPressed: (){
                              if(isEnabled){
                                controller.login();
                              }
                            },
                          ):InActiveButton(
                            color: isEnabled ? ColorManager.primary : Colors.grey.shade400,
                            text: 'login'.tr,
                            onPressed: (){
                            },
                          ),
                        );
                      }),

                      SizedBox(height: 10),
                      Center(
                        child: TextButton(
                          onPressed: () {
                            Get.toNamed(Routes.ADD_EMAIL);
                          },
                          child: Text(
                            'no_account_register_now'.tr,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              fontSize: 11,
                              color: ColorManager.boldBlack,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ShowLoader(isLoading: controller.isLoading),
        ],
      ),
    );
  }
}
