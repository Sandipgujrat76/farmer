import 'package:farmer_app/app/widgets/appbar_myprofile.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../data/utils/assets_manager.dart';
import '../../../../data/utils/color_manager.dart';
import '../../account/controllers/account_controller.dart';
import '../controllers/faq_controller.dart';

class FaqView extends StatelessWidget {
  const FaqView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AccountController>(
      init: AccountController(),
      builder: (controller) => Scaffold(
        appBar:  AppBarMyProfile(
          title: "faq".tr,
          backgroundColor: ColorManager.accent,
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: ColorManager.grey
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Image.asset(AssetsManager.bell,width: 18,height: 18,color: ColorManager.primary,),
                  )),
            )
          ],
        ),
        body: Padding(
          padding: EdgeInsets.all(12.0),
          child: Obx(() => ListView.builder(
              itemCount: controller.faqs.length,
              itemBuilder: (context, index) {
                final faq = controller.faqs[index];
                return Obx(() {
                  final isExpanded = controller.expandedIndex == index;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isExpanded ? ColorManager.l_grey : Colors.transparent,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    //margin: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      children: [
                        ListTile(
                          title: Text(faq.question,
                              style: GoogleFonts.nunitoSans(
                                  fontWeight: FontWeight.w600, fontSize: 16)),
                          trailing: Icon(
                            isExpanded
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                          ),
                          onTap: () => controller.toggle(index),
                        ),
                        if (isExpanded)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            child: Text(
                              faq.answer,
                              style: GoogleFonts.nunitoSans(fontSize: 14),
                            ),
                          ),
                      ],
                    ),
                  );
                });
              }
          )),
        ),
      ),
    );
  }
}
