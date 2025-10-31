import 'dart:io';

import 'package:farmer_app/app/widgets/appbar_myprofile.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../data/utils/assets_manager.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../../data/utils/crud_manager.dart';
import '../../../../widgets/textfield_item_widget.dart';
import '../controllers/my_profile_controller.dart';

class MyProfileView extends GetView<MyProfileController> {
  const MyProfileView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: AppBarMyProfile(
        title: "my_profile".tr,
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
      body: SingleChildScrollView(
        child: Column(
          spacing: 8,
          children: [
            Container(
              color: ColorManager.accent,
              padding: const EdgeInsets.only(bottom: 60),
              child: Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          Obx(()=>CircleAvatar(
                            radius: 50,
                            backgroundImage: controller.profileImage.value.isNotEmpty
                                ? controller.profileImage.value.startsWith('http')
                                ? NetworkImage(controller.profileImage.value)
                                : FileImage(File(controller.profileImage.value)) as ImageProvider
                                : null,
                            child: controller.profileImage.value.isEmpty
                                ? Icon(Icons.person, size: 40)
                                : null,
                          ),)
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            //const SizedBox(height: 16,),
            Container(
              transform: Matrix4.translationValues(0, -50, 0),
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(()=>buildField("Farmer ID", controller.agroprenursId.value)),
                  Obx(()=>buildField("Name", controller.name.value)),
                  Obx(()=>buildField("Address", controller.address.value)),
                  Obx(()=>buildEMailField("Email", controller.email.value,"Add Secondary Email")),
                  Obx(()=>buildPhoneField("Phone Number", controller.phone.value,"Add Emergency Number")),
                  // Obx(()=>buildField("Account Type", controller.accountType.value)),
                  // const SizedBox(height: 8),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     const Text("Password", style: TextStyle(fontWeight: FontWeight.w500)),
                  //     ElevatedButton(
                  //       style: ElevatedButton.styleFrom(
                  //         backgroundColor: ColorManager.primary,
                  //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  //       ),
                  //       onPressed: () {},
                  //       child: const Text("Change", style: TextStyle(color: Colors.white)),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            ),


            Container(
              width: Get.width,
              transform: Matrix4.translationValues(0, -50, 0),
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(()=>buildField("Aadhar Card Number", controller.aadhar.value.isNotEmpty?"${CrudManager.maskPhone(controller.aadhar.value)}":'Not Found')),
                  Obx(()=>buildField("Pan Number", controller.pan.value.isNotEmpty?"${CrudManager.maskPhone(controller.pan.value)}":"Not Found")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildField(String title, String value, {bool italic = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.nunitoSans(fontSize: 12, color: Colors.grey)),

          title=="Agropreneur ID"?Text('${value}',
              style: GoogleFonts.nunitoSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontStyle: italic ? FontStyle.italic : FontStyle.normal,
                  color: ColorManager.boldBlack
              )):title=="Pan Number"?Text('${value.toUpperCase()}',
              style: GoogleFonts.nunitoSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontStyle: italic ? FontStyle.italic : FontStyle.normal,
                  color: ColorManager.boldBlack
              )):Text('${value.capitalize}',
              style: GoogleFonts.nunitoSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontStyle: italic ? FontStyle.italic : FontStyle.normal,
                  color: ColorManager.boldBlack
              )),
        ],
      ),
    );
  }
  Widget buildEMailField(String title, String value, String buttonText, {bool italic = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start, // Changed from center to start
            children: [
              Flexible( // Wrap with Flexible to prevent overflow
                child: Text(
                  title,
                  style: GoogleFonts.nunitoSans(
                    fontSize: 12,
                    color: Colors.grey,
                    height: 1.2, // Adjust line height if needed
                  ),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.only(top: 2,bottom: 2), // Remove default padding
                  minimumSize: Size.zero, // Remove minimum size constraints
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap, // Shrink tap target
                ),
                onPressed: () {},
                child: Text(
                  buttonText,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.nunitoSans(
                    color: ColorManager.primaryDark,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    height: 1.2, // Match line height with title
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 4), // Add small spacing between title and value
          Text(
            value,
            style: GoogleFonts.nunitoSans(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              fontStyle: italic ? FontStyle.italic : FontStyle.normal,
              color: ColorManager.boldBlack,
              height: 1.2, // Consistent line height
            ),
          ),
        ],
      ),
    );
  }
  Widget buildPhoneField(String title, String value, String buttonText, {bool italic = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: GoogleFonts.nunitoSans(fontSize: 12, color: Colors.grey)),
              Text('${value.capitalize}',
                  style: GoogleFonts.nunitoSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      fontStyle: italic ? FontStyle.italic : FontStyle.normal,
                      color: ColorManager.boldBlack
                  )),
            ],
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.only(top: 2,bottom: 2), // Remove default padding
                minimumSize: Size.zero, // Remove minimum size constraints
                tapTargetSize: MaterialTapTargetSize.shrinkWrap, // Shrink tap target
              ),
              onPressed: () {
                Get.bottomSheet(
                  PhoneEditBottomSheet(),
                  isScrollControlled: true,
                  backgroundColor: ColorManager.background,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                );
              },
              child: Text(
                buttonText,
                textAlign: TextAlign.center,
                style: GoogleFonts.nunitoSans(
                    color: ColorManager.primaryDark,
                    fontSize: 12,
                    fontWeight: FontWeight.w700
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

}
