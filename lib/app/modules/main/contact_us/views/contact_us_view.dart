import 'package:farmer_app/app/modules/main/account/controllers/account_controller.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../data/utils/assets_manager.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../../widgets/appbar_myprofile.dart';
import '../../../../widgets/custom_snacbar.dart';
import '../../../../widgets/email_query_widget.dart';
import '../../../../widgets/show_loader.dart';
import '../controllers/contact_us_controller.dart';

class ContactUsView extends GetView<AccountController> {
  const ContactUsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorManager.background, // light gray background
        appBar: AppBarMyProfile(
          title: "contact_us".tr,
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
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildChannelTile(
                    icon: Icons.email_outlined,
                    label: 'E-mail'.tr,
                    onTap: () => Get.bottomSheet(
                      EmailQuerySheet(),
                      isScrollControlled: true,
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildChannelTile(
                    icon: Icons.phone_outlined,
                    label: 'Phone'.tr,
                    onTap: () async {
                      final Uri dialUri = Uri(scheme: 'tel', path: '1234567890');
                      if (await canLaunchUrl(dialUri)) {
                        await launchUrl(dialUri, mode: LaunchMode.externalApplication);
                      } else {
                        CustomSnackbar.showError('Error'.tr, 'Could not open dialer'.tr);
                      }
                    },
                  ),
                ],
              ),
            ),
            ShowLoader(isLoading: controller.isLoading)
          ],
        )
    );
  }

  Widget _buildChannelTile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Icon(icon, color: ColorManager.primaryDark),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.nunitoSans(
                  fontSize: 16,
                  color: ColorManager.boldBlack,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color:  ColorManager.primaryDark),
          ],
        ),
      ),
    );
  }
}
