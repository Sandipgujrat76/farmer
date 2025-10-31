import 'dart:io';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../data/utils/assets_manager.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../home/controllers/home_controller.dart';
import '../controllers/account_controller.dart';

class AccountView extends GetView<AccountController> {
  const AccountView({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AccountController());
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: ColorManager.background,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(() => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 20),

                  // Centered Avatar with QR on Right using Stack
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundImage: controller.profileImage.value.isNotEmpty
                                  ? controller.profileImage.value.startsWith('http')
                                  ? NetworkImage(controller.profileImage.value)
                                  : FileImage(File(controller.profileImage.value)) as ImageProvider
                                  : null,
                              child: controller.profileImage.value.isEmpty
                                  ? Icon(Icons.person, size: 40)
                                  : null,
                            ),
                          ],
                        ),
                      ),
                      // Align(
                      //   alignment: Alignment.centerRight,
                      //   child: Container(
                      //     margin: EdgeInsets.only(right: 16),
                      //     padding: EdgeInsets.all(10),
                      //     decoration: BoxDecoration(
                      //       border: Border.all(color: Colors.grey.shade300),
                      //       borderRadius: BorderRadius.circular(12),
                      //       color: Theme.of(context).brightness == Brightness.dark
                      //           ? ColorManager.primaryDark.withOpacity(0.1)
                      //           : Colors.grey.shade100,
                      //     ),
                      //     child:Obx(() => GestureDetector(
                      //       //onTap: () => showQrBottomSheet(Get.context!, controller.qrValue.value),
                      //       child: QrImageView(
                      //         data: controller.qrValue.value,
                      //         version: QrVersions.auto,
                      //         size: 60.0,
                      //       ),
                      //     )),
                      //
                      //     // Image.asset(
                      //     //   'assets/images/user_qr.png',
                      //     //   width: 60,
                      //     //   height: 60,
                      //     //   fit: BoxFit.contain,
                      //     // ),
                      //   ),
                      // ),
                    ],
                  ),

                  SizedBox(height: 10),

                  // Name & Designation
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Obx(() => Text(
                        controller.userName.value.capitalize ?? '',
                        style: GoogleFonts.notoSans(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).textTheme.bodyLarge?.color,
                        ),
                      )),
                      Obx(() => Text(
                        controller.designation.value,
                        style: GoogleFonts.notoSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: isDark
                              ? ColorManager.background
                              : ColorManager.splashBlack,
                        ),
                      ))
                    ],
                  ),

                  SizedBox(height: 10),
                ],
              )),

              SizedBox(height: 20),
              _buildMenuSection(context, [
                SizedBox(height: 6),
                _buildMenuItem(context, Icons.account_circle_outlined, "Menu1"),
                _divider(),
                _buildMenuItem(context, Icons.account_circle_outlined, "Menu2"),
                _divider(),
                _buildMenuItem(context, Icons.account_circle_outlined, "Menu3"),
                _divider(),
                _buildMenuItem(context, Icons.account_circle_outlined, "Menu4"),
                _divider(),
                _buildMenuItem(context, Icons.account_circle_outlined, "Menu5"),
                _divider(),
                _buildMenuItem(context, Icons.account_circle_outlined, "Change Language"),
                _divider(),
                _buildMenuItem(context, Icons.account_circle_outlined, "My Profile"),
                _divider(),
                _buildMenuItem(context, Icons.account_circle_outlined, "Our Story"),
                SizedBox(height: 6),
              ]),
              SizedBox(height: 10),
              _buildMenuSection(context, [
                SizedBox(height: 8),

                _buildMenuItem(context, AssetsManager.question, "Frequently Asked Questions"),
                _divider(),
                _buildMenuItem(context, AssetsManager.call, "Contact Us"),
                _divider(),
                // _buildMenuItem(context, AssetsManager.chat, "Chat with Us"),
                // _divider(),
                _buildMenuItem(context, AssetsManager.delete, "Account Management"),
                SizedBox(height: 6),
              ]),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.bottomCenter,
                child: _buildLogoutButton(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _divider() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12.0),
    child: Divider(color: ColorManager.lightBlack),
  );

  Widget _buildMenuSection(BuildContext context, List<Widget> items) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? ColorManager.boldBlack : ColorManager.background,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Column(children: items),
    );
  }

  Widget _buildMenuItem(BuildContext context, dynamic icon, String title) {
    final HomeController controller = Get.put(HomeController());
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: () => controller.handleMenuTap(title),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 2),
        margin: EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  icon is IconData
                      ? Icon(icon, size: 24, color: ColorManager.emailBlack)
                      : Image.asset(icon, width: 24, height: 24),
                  SizedBox(width: 12),
                  Text(
                    title,
                    style: GoogleFonts.nunitoSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildLogoutButton(BuildContext context) {
    final theme = Theme.of(Get.context!);
    final isDark = Theme.of(Get.context!).brightness == Brightness.dark;
    final iconColor = theme.iconTheme.color;
    final textColor = theme.textTheme.bodyLarge?.color;

    return ListTile(
      leading: Image.asset(
        AssetsManager.logout,
        width: 24,
        height: 24,
        color: iconColor,
      ),
      title: Text(
        "Logout",
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: textColor,
        ),
      ),
      onTap: () {
        Get.defaultDialog(
          title: "Logout".tr,
          middleText: "Are you sure you want to logout?".tr,
          titleStyle: GoogleFonts.nunitoSans(fontSize: 18, fontWeight: FontWeight.bold),
          middleTextStyle: GoogleFonts.nunitoSans(fontSize: 16),
          confirm: ElevatedButton(
            onPressed: () async => await controller.logOut(),
            style: ElevatedButton.styleFrom(backgroundColor: ColorManager.primary),
            child: Text("Yes".tr, style: GoogleFonts.nunitoSans(color: Colors.white)),
          ),
          cancel: ElevatedButton(
            onPressed: () => Get.back(),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
            child: Text("No".tr, style: GoogleFonts.nunitoSans(color: Colors.white)),
          ),
        );
      },
    );
  }


}