import 'package:farmer_app/app/data/utils/crud_manager.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/utils/color_manager.dart';

class OnboardingAppBar extends StatelessWidget implements PreferredSizeWidget {
  final double height;
  final int currentStep;
  final String appBarText;

  const OnboardingAppBar({
    super.key,
    this.height = kToolbarHeight + 12,
    required this.currentStep,
    required this.appBarText,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: ColorManager.accent,
      toolbarHeight: height,
      automaticallyImplyLeading: false,
      flexibleSpace: Column(
        children: [
          // Progress Indicator
          Container(
            height: 4,
            margin: const EdgeInsets.only(top: 30, left: 8, right: 8),
            child: Row(
              children: List.generate(10, (index) {
                return Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: index <= currentStep
                          ? ColorManager.primary
                          : ColorManager.grey,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }),
            ),
          ),
          // AppBar Content
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Back button
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: InkWell(
                      onTap: Get.back,
                      child: Icon(
                        Icons.arrow_back_ios,
                        size: 24,
                        color: ColorManager.boldBlack,
                      ),
                    ),
                  ),
                ),

                // Centered title
                Center(
                  child: Text(
                    appBarText.tr,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: ColorManager.error,
                    ),
                  ),
                ),

                // Action button (Clear)
                // Align(
                //   alignment: Alignment.centerRight,
                //   child: Padding(
                //     padding: const EdgeInsets.only(right: 16),
                //     child: InkWell(
                //       onTap: () async {
                //        await CrudManager.clearData();
                //       },
                //       child: Icon(
                //         Icons.delete_outline,
                //         size: 24,
                //         color: ColorManager.error,
                //       ),
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
