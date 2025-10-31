import 'package:farmer_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../data/utils/assets_manager.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../../data/utils/stage_navigator.dart';
import '../controllers/language_controller.dart';

class LanguageView extends GetView<LanguageController> {
  const LanguageView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/splash.jpg', // Replace with your background image
              fit: BoxFit.cover,
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(),
              Center(
                child: Image.asset(
                  AssetsManager.app_log, // Replace with your logo
                  width: 162,
                  height: 97,
                ),
              ),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Obx(
                      () => Container(
                    width: 257,
                    height: 40,
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: ColorManager.grey,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: controller.selectedLanguage.value == "Choose language".tr
                            ? null
                            : controller.selectedLanguage.value,
                        hint: Text("Choose language".tr,style: GoogleFonts.nunitoSans(
                            fontSize: 14,fontWeight: FontWeight.w400,color: ColorManager.boldBlack
                        ),),
                        icon: Icon(Icons.arrow_drop_down),
                        onChanged: (String? newValue) {
                          if (newValue != null) {
                            controller.updateLanguage(newValue);
                            if(controller.stageValue.value==0||controller.stageValue.value==1){
                              Get.toNamed('/add-email');
                            }else
                              StageNavigator.navigateBasedOnStage(controller.stageValue.value, comingFrom: 'user_email');
                            //Get.toNamed('/add-email');
                          }
                        },
                        items: controller.languages.map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value,style: GoogleFonts.nunitoSans(
                                fontSize: 14,fontWeight: FontWeight.w400,color: ColorManager.boldBlack
                            ),),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ),
              Spacer(),
            ],
          ),
        ],
      ),
    );
  }
}
