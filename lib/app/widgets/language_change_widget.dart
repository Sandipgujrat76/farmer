import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/utils/color_manager.dart';
import '../modules/main/account/controllers/account_controller.dart';

class LanguageBottomSheet extends StatelessWidget {
  final AccountController controller = Get.put(AccountController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: ColorManager.langUnSelectColor,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "Select Language".tr,
                style: GoogleFonts.nunitoSans(
                    fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const Spacer(),
              // FloatingActionButton.small(
              //   backgroundColor: ColorManager.langColor,
              //   elevation: 2,
              //   onPressed: () {},
              //   child: const Icon(Icons.edit, color: Colors.white, size: 20),
              // )
            ],
          ),

          const SizedBox(height: 16),

          // Language Chips
          Obx(() => Wrap(
            spacing: 12,
            runSpacing: 12,
            children: controller.languages
                .map(
                  (lang) => ChoiceChip(
                label: Text(lang,
                    style: GoogleFonts.nunitoSans(
                      fontWeight: FontWeight.w600,
                    )),
                selected: controller.selectedLanguage.value == lang,
                checkmarkColor: controller.selectedLanguage.value == lang?Colors.white
                    : ColorManager.langColor,
                selectedColor: ColorManager.langColor,
                backgroundColor: ColorManager.langUnSelectColor,
                labelStyle: TextStyle(
                  color: controller.selectedLanguage.value == lang
                      ? Colors.white
                      : ColorManager.langColor,
                ),
                onSelected: (_) {
                  controller.selectedLanguage.value = lang;
                  controller.updateLanguage(lang);
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            )
                .toList(),
          )),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
