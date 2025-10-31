import 'package:farmer_app/app/data/utils/url_endpoints.dart';
import 'package:farmer_app/app/data/widgets/qr_code.dart';
import 'package:farmer_app/app/widgets/onboarding_appbar.dart';
import 'package:farmer_app/app/widgets/show_loader.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../../data/widgets/common_widgets.dart';
import '../controllers/scan_qr_controller.dart';

class ScanQrView extends GetView<ScanQrController> {
  const ScanQrView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: OnboardingAppBar(
        currentStep: 4,
        appBarText: 'scan_agropreneur_qr'.tr,
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 50),
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center, // Center vertically
                    crossAxisAlignment: CrossAxisAlignment.start, // Start horizontally
                    children: [
                      Obx(() => controller.agro_info.isEmpty
                          ? Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Center(
                          child: Text(
                            "scan_qr_instruction".tr, // Translated
                            style: GoogleFonts.nunitoSans(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      )
                          : const SizedBox()),

                      Center(
                        child: Obx(() => controller.agro_info.isEmpty
                            ? Icon(Icons.qr_code_2, size: 200, color: ColorManager.boldBlack)
                            : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.network('${UrlManager.image_accountBase_url}${controller.agro_info['picture']}'),
                            const SizedBox(height: 10),
                            Text(
                              '${controller.agro_info['given_name']} ${controller.agro_info['family_name']}\n${controller.scannedData.value}',
                              style: GoogleFonts.nunitoSans(fontSize: 18),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        )),
                      ),

                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Obx(() => Column(
                          children: [
                            RoundedButton(
                              color: ColorManager.primary,
                              text: controller.agro_info.isEmpty
                                  ? 'scan'.tr // Translated
                                  : 'proceed'.tr, // Translated
                              onPressed: () {
                                if (controller.scannedData.value.isEmpty) {
                                  Get.to(() => QRScannerView());
                                } else {
                                  controller.submitQR(controller.scannedData.value);
                                }
                              },
                            ),
                            if (controller.agro_info.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 12.0),
                                child: RoundedButton(
                                  color: ColorManager.primaryDark,
                                  text: 'scan_again'.tr, // Translated
                                  onPressed: () {
                                    controller.scannedData.value = '';
                                    controller.agro_info.clear();
                                    Get.to(() => QRScannerView());
                                  },
                                ),
                              ),
                          ],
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

