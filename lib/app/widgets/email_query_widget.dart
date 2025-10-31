import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/utils/color_manager.dart';
import '../modules/main/account/controllers/account_controller.dart';

class EmailQuerySheet extends StatelessWidget {
  final controller = Get.put(AccountController());

  InputDecoration inputDecoration(String label, RxnString error) {
    return InputDecoration(
      labelText: label,
      labelStyle: GoogleFonts.nunitoSans(color: ColorManager.boldBlack,fontSize: 14),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: ColorManager.lightBlack),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: ColorManager.primary),
      ),
      errorText: error.value,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: 24,
        left: 16,
        right: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Submit a Query',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),

            Obx(() => TextField(
              controller: controller.nameController,
              onChanged: (val) => controller.name.value = val,
              decoration: inputDecoration('Name', controller.nameError),
              cursorColor: ColorManager.primary,
              enabled: false,
            )),
            SizedBox(height: 12),

            Obx(() => TextField(
              controller: controller.emailController,
              onChanged: (val) => controller.email.value = val,
              decoration: inputDecoration('Email', controller.emailError),
              keyboardType: TextInputType.emailAddress,
              cursorColor: ColorManager.primary,
              enabled: false,
            )),
            SizedBox(height: 12),

            Obx(() => TextField(
              controller: controller.queryController,
              onChanged: (val) => controller.query.value = val,
              maxLines: 5,
              maxLength: 500,
              cursorColor: ColorManager.primary,
              decoration: inputDecoration('Your Query', controller.queryError)
                  .copyWith(alignLabelWithHint: true),
            )),
            SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: controller.validateAndSubmit,
                child: Text('Submit',style: GoogleFonts.nunitoSans(color: ColorManager.background,fontSize: 16,fontWeight: FontWeight.w700),),
              ),
            )
          ],
        ),
      ),
    );
  }
}

