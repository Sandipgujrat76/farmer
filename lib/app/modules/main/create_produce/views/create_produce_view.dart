import 'package:farmer_app/app/widgets/customappbar_with_no_icon.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../data/utils/color_manager.dart';
import '../../../../widgets/action_button.dart';
import '../../../../widgets/build_tab_widget.dart' show AddProduceWidgets;
import '../../../../widgets/show_loader.dart';
import '../controllers/create_produce_controller.dart';

class CreateProduceView extends GetView<CreateProduceController> {
  const CreateProduceView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: CustomAppBarWithNoIcons(title: 'Add Produce'.tr),
      body: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Products of farmer:", style: GoogleFonts.nunitoSans(fontSize: 18)),
                    Obx(()=>Text('${controller.farmerName.value.capitalize}', style: GoogleFonts.nunitoSans(fontSize: 24, fontWeight: FontWeight.bold))),
                    Obx(()=>Text(controller.village.value, style: GoogleFonts.nunitoSans(fontSize: 16)),),
                    const SizedBox(height: 20),

                    Row(
                      children: [
                        AddProduceWidgets.buildTab("General Info", 0),
                        const SizedBox(width: 10),
                        AddProduceWidgets.buildTab("Specifications", 1),
                      ],
                    ),
                    const SizedBox(height: 20),

                    Expanded(
                      child: SingleChildScrollView(
                        child: Obx(() => controller.activeTabIndex.value == 0
                            ? AddProduceWidgets.buildGeneralInfoForm(controller)
                            : Center(child: TextFormField(
                          controller: controller.specificationController,
                          maxLines: 6,
                          cursorColor: ColorManager.primary,
                          decoration: InputDecoration(
                            hintText: "Add Product Specification".tr,
                            hintStyle: GoogleFonts.nunitoSans(fontSize: 14),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: ColorManager.primaryDark),
                            ),
                            contentPadding: const EdgeInsets.all(16),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(color: ColorManager.grey),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(color: ColorManager.primary),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(color: ColorManager.error),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(color: ColorManager.error),
                            ),
                          ),
                        ))),
                      ),
                    ),

                    ActionButtons(
                      onCancel: () => Get.back(),
                      onSave: controller.saveProduce,
                    ),
                  ],
                ),
              ),
              ShowLoader(isLoading: controller.isLoading),
            ],
          )
      ),
    );
  }
}
