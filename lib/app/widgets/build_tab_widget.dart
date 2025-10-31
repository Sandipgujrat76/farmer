import 'package:farmer_app/app/modules/main/create_produce/controllers/create_produce_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/models/amtpl_product_model.dart';
import '../data/utils/color_manager.dart';
import 'custom_textfield.dart';
import 'date_display_widget.dart';
import 'dropdown_widgets.dart';

class AddProduceWidgets{
  AddProduceWidgets._();

  static Widget buildTab(String label, int index) {
    final controller = Get.find<CreateProduceController>();

    return Obx(() {
      final isSelected = controller.activeTabIndex.value == index;

      return GestureDetector(
        onTap: () => controller.setActiveTab(index),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? ColorManager.primaryDark : Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            style: GoogleFonts.nunitoSans(
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    });
  }

  static Widget buildGeneralInfoForm(CreateProduceController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        DropdownField(
          label: "Product Category",
          items: controller.productCategories,
          value: controller.selectedCategory.value,
          onChanged: controller.setCategory,
        ),

        buildProductDropdown("Product", controller.selectedProduct,controller.selectedProductId, controller.products),

        // CustomTextField(
        //   label: "Product Type",
        //   controller: controller.proTypeController,
        //   onChanged: null,
        // ),

        CustomTextField(
          label: "Currency",
          controller: controller.currencyController,
          onChanged: null,
        ),
        CustomTextField(
          label: "Quantity (MT)",
          controller: controller.quantityController,
          onChanged: (_) => controller.calculateTotalAmount(),
        ),
        CustomTextField(
          label: "Price Rs. / MT",
          controller: controller.priceController,
          onChanged: (_) => controller.calculateTotalAmount(),
        ),
        DropdownField(
          label: "Harvest Year",
          items: controller.years,
          value: controller.selectedYear.value,
          onChanged: controller.setHarvestYear,
        ),
        DropdownField(
          label: "Harvest Month",
          items: controller.months,
          value: controller.selectedMonth.value,
          onChanged: controller.setHarvestMonth,
        ),
        CustomTextField(
          label: "Total Amount: Rs.",
          controller:controller.amountController,
          onChanged: null,
        ),
        DateDisplay(
          label: "Expiry Date",
          dateRx: controller.dateAdded,
        ),

        buildPaymentDropdown("Payment Method", controller.selectedPayment),
      ],
    );
  }

  static Widget buildProductDropdown(
      String label,
      RxString selectedProductId,
      RxString selectedGrade,
      List<AMTPLProduct> products,
      ) {
    final proController = Get.put(CreateProduceController());
    final controller= Get.put(CreateProduceController());

    // Group products by ProductName
    final Map<String, List<AMTPLProduct>> productGroups = {};
    for (var product in products) {
      productGroups.putIfAbsent(product.ProductName, () => []).add(product);
    }

    // All available product IDs
    final allProductIds = products.map((p) => p.ProductID).toSet();

    // Validate selected product ID
    final selectedProductIdSafe = allProductIds.contains(selectedProductId.value)
        ? selectedProductId.value
        : null;

    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.nunitoSans(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: ColorManager.boldBlack,
            ),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: selectedProductIdSafe,
            onChanged: (value) {
              if (value != null) {
                selectedProductId.value = value;
                selectedGrade.value = '';

                final selectedProduct = products.firstWhere(
                      (p) => p.ProductID == value,
                  orElse: () => products.first,
                );

                //proController.id.value = value;
                //proController.productName.value = selectedProduct.ProductName;
              }
            },
            decoration: InputDecoration(
              hintText: 'Select $label',
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: ColorManager.grey),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: ColorManager.grey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: ColorManager.primary),
              ),
            ),
            items: productGroups.entries.map((entry) {
              final firstProduct = entry.value.first;
              return DropdownMenuItem<String>(
                value: firstProduct.ProductID,
                child: Text(
                  entry.key,
                  style: GoogleFonts.nunitoSans(
                    color: ColorManager.boldBlack,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              );
            }).toList(),
          ),

          if (selectedProductId.value.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              'Select Grade',
              style: GoogleFonts.nunitoSans(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: ColorManager.boldBlack,
              ),
            ),
            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              value: selectedGrade.value.isEmpty ? null : selectedGrade.value,
              onChanged: (value) {
                if (value != null) {
                  selectedGrade.value = value;
                  proController.proTypeController.text = value;
                  debugPrint('GradeController: ${proController.proTypeController.text}');
                  for (int i = 0; i <controller.products.length; i++) {
                    if (controller.products[i].Grade == proController.proTypeController.text) {
                      //selectedProduct.value = addProductController.products[i].ProductName;
                      //selectedProductId.value = id.value;
                      //8438cc54-3721-11f0-9240-0692f9ddb989
                      var gid=products[i].ProductID;
                      var gName=products[i].ProductName;
                      proController.id.value=gid;
                      proController.productName.value=gName;
                      debugPrint('gradeName: ${products[i].Grade}');
                      debugPrint('gradeId: ${gid}');
                      debugPrint('gName: ${gName}');
                    }
                  }

                  final matchedProduct = products.firstWhere(
                        (p) => p.ProductID == selectedProductId.value && p.Grade == value,
                    orElse: () => products.first,
                  );

                  //proController.id.value = matchedProduct.ProductID;
                  //proController.productName.value = matchedProduct.ProductName;

                  debugPrint('Selected: ${matchedProduct.ProductName} - ${matchedProduct.Grade}');
                }
              },
              decoration: InputDecoration(
                hintText: 'Select Grade',
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: ColorManager.grey),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: ColorManager.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: ColorManager.primary),
                ),
              ),
              items: (productGroups[products
                  .firstWhere((p) => p.ProductID == selectedProductId.value,
                  orElse: () => products.first)
                  .ProductName] ??
                  [])
                  .map((product) => DropdownMenuItem<String>(
                value: product.Grade,
                child: Text(
                  product.Grade,
                  style: GoogleFonts.nunitoSans(
                    color: ColorManager.boldBlack,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ))
                  .toList(),
            ),
          ],

          const SizedBox(height: 12),
        ],
      );
    });
  }

  static Widget buildPaymentDropdown(String label, RxString selected) {
    final controller = Get.put(CreateProduceController());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.nunitoSans(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: ColorManager.boldBlack,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: 'UPI',
          decoration: InputDecoration(
            hintText: 'Select $label',
            hintStyle: GoogleFonts.nunitoSans(
              color: ColorManager.boldBlack,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            filled: true,
            fillColor: Colors.white,
            labelStyle: GoogleFonts.nunitoSans(
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: ColorManager.grey),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: ColorManager.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: ColorManager.primary),
            ),
          ),
          items: [
            DropdownMenuItem(
              value: 'UPI',
              child: Text(
                'UPI',
                style: GoogleFonts.nunitoSans(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ],
          onChanged: null, // Keeps it static
        ),


        const SizedBox(height: 12),
      ],
    );
  }
}