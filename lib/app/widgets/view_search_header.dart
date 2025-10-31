import 'package:farmer_app/app/modules/main/view_invoice/controllers/view_invoice_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/utils/color_manager.dart';
import 'package:intl/intl.dart';

class ViewSearchHeader extends StatelessWidget {
  final String hint;
  final controller = Get.find<ViewInvoiceController>();

  ViewSearchHeader({super.key, required this.hint});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [

          Expanded(
            child: Obx(() {
              final isError = controller.isFocused.value && controller.searchController.text.trim().isEmpty;

              return GestureDetector(
                onTap: () {
                  controller.isFocused.value = true;
                  FocusScope.of(context).requestFocus(controller.searchFocusNode);
                },
                child: Container(
                  height: 50,
                  child: TextFormField(
                    readOnly: false,
                    cursorColor: ColorManager.primaryDark,
                    controller: controller.searchController,
                    focusNode: controller.searchFocusNode,
                    decoration: InputDecoration(
                      hintText: hint,
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: const Icon(Icons.mic),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: ColorManager.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: isError ? ColorManager.error : ColorManager.primaryDark,
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: ColorManager.error),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: ColorManager.error),
                      ),
                    ),
                  ),
                ),
              );
            })


          ),

          const SizedBox(width: 8),

          /// Filter Button
          Obx(() => GestureDetector(
            onTap: () {
              controller.selectedAction.value =
              controller.selectedAction.value == 'filter' ? '' : 'filter';
              showFilterBottomSheet(context);
            },
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: controller.selectedAction.value == 'filter'
                    ? ColorManager.primary
                    : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ColorManager.grey),
              ),
              child: Icon(
                Icons.list,
                size: 24,
                color: controller.selectedAction.value == 'filter'
                    ? Colors.white
                    : ColorManager.textHint,
              ),
            ),
          )),

          const SizedBox(width: 8),

          /// Sort Button
          Obx(() => GestureDetector(
            onTap: () {
              controller.selectedAction.value =
              controller.selectedAction.value == 'sort' ? '' : 'sort';
              showSortBottomSheet(context);
              controller.selectedAction.value ='sort';
            },
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: controller.selectedAction.value == 'sort'
                    ? ColorManager.primary
                    : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ColorManager.grey),
              ),
              child: Icon(
                Icons.swap_vert,
                size: 24,
                color: controller.selectedAction.value == 'sort'
                    ? Colors.white
                    : ColorManager.textHint,
              ),
            ),
          )),
        ],
      ),
    );
  }

  void showFilterBottomSheet(BuildContext context) {
    Get.bottomSheet(
      isDismissible: false,
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Filter by", style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 16),

              buildExpandableItem(
                label: "Joined Date Range",
                isExpanded: controller.isJoinedExpanded,
                child: buildDateRangePicker(context),
              ),
              buildExpandableItem(
                label: "Village",
                isExpanded: controller.isVillageExpanded,
                child: buildDropdown("Village", controller.village, ['Village A', 'Village B']),
              ),
              buildExpandableItem(
                label: "Product",
                isExpanded: controller.isProductExpanded,
                child: buildDropdown("Product", controller.product, ['Tomato', 'Potato']),
              ),
              buildExpandableItem(
                label: "Holding Area",
                isExpanded: controller.isHoldingAreaExpanded,
                child: buildRangeSlider("Holding Area", controller.holdingAreaStart, controller.holdingAreaEnd, 0, 100,'area'),
              ),
              buildExpandableItem(
                label: "Pending Approval",
                isExpanded: controller.isPendingApprovalExpanded,
                child: buildDropdown("Pending Approval", controller.pendingApproval, ['Yes', 'No']),
              ),
              buildExpandableItem(
                label: "Product Quantity",
                isExpanded: controller.isProductQtyExpanded,
                child: buildRangeSlider("Product Quantity", controller.productQtyStart, controller.productQtyEnd, 0, 500,'quantity'),
              ),

              const SizedBox(height: 24),
              Row(
                //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorManager.error,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Get.back();
                    },
                    child: Text("Cancel".tr,style: GoogleFonts.nunitoSans(color: Colors.white,fontSize: 14,fontWeight: FontWeight.w700)),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Get.back();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorManager.primaryDark,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ), child: Text("Apply".tr,style: GoogleFonts.nunitoSans(color: Colors.white,fontSize: 14,fontWeight: FontWeight.w700)),
                  )
                ],
              )
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget buildDropdown(String label, RxString selected, List<String> items) {
    return Obx(() => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 4),
        DropdownButtonFormField<String>(
          value: selected.value.isEmpty ? null : selected.value,
          onChanged: (value) => selected.value = value ?? '',
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: ColorManager.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: ColorManager.primary),
            ),
          ),
          dropdownColor: Colors.white,
          itemHeight: 48,
          menuMaxHeight: 300,
          items: items
              .map(
                (item) => DropdownMenuItem<String>(
              value: item,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  item,
                  style: GoogleFonts.nunitoSans(
                    color: ColorManager.boldBlack,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          )
              .toList(),
        ),
        const SizedBox(height: 12),
      ],
    ));
  }

  Widget buildRangeSlider(String label, RxDouble start, RxDouble end, double min, double max,String content) {
    return Obx(() => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //Text('$label (${start.value.toInt()} - ${end.value.toInt()})'),
        SliderTheme(
            data: SliderTheme.of(Get.context!).copyWith(
              activeTrackColor: ColorManager.primary,
              inactiveTrackColor: ColorManager.primary.withOpacity(0.3),
              thumbColor: ColorManager.primary,
              overlayColor: ColorManager.primary.withOpacity(0.2),
              valueIndicatorColor: ColorManager.primary,
            ),
            child: RangeSlider(
              values: RangeValues(start.value, end.value),
              min: min,
              max: max,
              divisions: 10,
              activeColor: ColorManager.primaryDark,
              inactiveColor: ColorManager.grey,
              labels: RangeLabels(
                content=='area'?'${start.value.toStringAsFixed(0)}Acre':'${start.value.toStringAsFixed(0)}MT',
                content=='area'?'${start.value.toStringAsFixed(0)}Acre':'${end.value.toStringAsFixed(0)}MT',
              ),
              onChanged: (RangeValues values) {
                start.value = values.start;
                end.value = values.end;
              },
            )
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(11, (index) {
              final value = (min + ((max - min) / 10) * index).toInt();
              return Text('$value', style: GoogleFonts.nunitoSans(fontSize: 12));
            }),
          ),
        ),
        const SizedBox(height: 12),
      ],
    ));
  }

  Widget buildExpandableItem({
    required String label,
    required RxBool isExpanded,
    required Widget child,
  }) {
    return Obx(() => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(label, style: GoogleFonts.nunitoSans(fontWeight: FontWeight.w400)),
          trailing: Icon(
            isExpanded.value ? Icons.expand_less : Icons.expand_more,
            color: ColorManager.primary,
          ),
          onTap: () => isExpanded.value = !isExpanded.value,
        ),
        if (isExpanded.value) child,
      ],
    ));
  }

  Widget buildDateRangePicker(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () async {
              DateTime? picked = await showDatePicker(
                context: context,
                initialDate: controller.joinedStartDate.value ?? DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: controller.joinedEndDate.value ?? DateTime(2100),
                builder: (context, child) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: ColorScheme.light(
                        primary: ColorManager.primary,
                        onPrimary: Colors.white,
                        onSurface: Colors.black,
                      ),
                      textButtonTheme: TextButtonThemeData(
                        style: TextButton.styleFrom(
                          foregroundColor: ColorManager.primary,
                        ),
                      ),
                    ),
                    child: child!,
                  );
                },
              );
              if (picked != null) {
                controller.joinedStartDate.value = picked;
                if (controller.joinedEndDate.value != null &&
                    picked.isAfter(controller.joinedEndDate.value!)) {
                  controller.joinedEndDate.value = null;
                }
              }
            },
            child: Obx(() => Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                controller.joinedStartDate.value != null
                    ? "From: ${DateFormat('dd/MM/yyyy').format(controller.joinedStartDate.value!)}"
                    : "From Date",
                style: GoogleFonts.nunitoSans(fontSize: 14),
              ),
            )),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: GestureDetector(
            onTap: () async {
              DateTime firstDate = controller.joinedStartDate.value ?? DateTime(2000);
              DateTime? picked = await showDatePicker(
                context: context,
                initialDate: controller.joinedEndDate.value ?? firstDate,
                firstDate: firstDate,
                lastDate: DateTime(2100),
                builder: (context, child) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: ColorScheme.light(
                        primary: ColorManager.primary,
                        onPrimary: Colors.white,
                        onSurface: Colors.black,
                      ),
                      textButtonTheme: TextButtonThemeData(
                        style: TextButton.styleFrom(
                          foregroundColor: ColorManager.primary,
                        ),
                      ),
                    ),
                    child: child!,
                  );
                },
              );
              if (picked != null) {
                controller.joinedEndDate.value = picked;
              }
            },
            child: Obx(() => Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                controller.joinedEndDate.value != null
                    ? "To: ${DateFormat('dd/MM/yyyy').format(controller.joinedEndDate.value!)}"
                    : "To Date",
                style: GoogleFonts.nunitoSans(fontSize: 14),
              ),
            )),
          ),
        ),
      ],
    );
  }


  void showSortBottomSheet(BuildContext context) {
    final options = [
      "Name (A to Z)",
      "Name (Z to A)",
      "Joined",
      "Village",
      "Product",
      "Holding Area",
      "Pending Approval",
      "Product Quantity (High to Low)",
      "Product Quantity (Low to High)"
    ];

    Get.bottomSheet(
      isDismissible: false,
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Sort by", style: Theme.of(context).textTheme.titleMedium),

            const SizedBox(height: 16),
            ...options.map((option) => Obx(
                  () => ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 0),
                title: Text(option, style: Theme.of(context).textTheme.bodyMedium),
                trailing: Radio<String>(
                  value: option,
                  groupValue: controller.selectedSort.value,
                  onChanged: (value) {
                    controller.selectedSort.value = value!;
                    debugPrint('SortValue: ${controller.selectedSort.value}');
                  },
                  activeColor: ColorManager.primaryDark,
                ),
              ),
            )),

            const SizedBox(height: 24),
            Row(
              //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorManager.error,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Get.back();
                  },
                  child: Text("Cancel".tr,style: GoogleFonts.nunitoSans(color: Colors.white,fontSize: 14,fontWeight: FontWeight.w700)),
                ),
                ElevatedButton(
                  onPressed: () {
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorManager.primaryDark,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ), child: Text("Apply".tr,style: GoogleFonts.nunitoSans(color: Colors.white,fontSize: 14,fontWeight: FontWeight.w700)),
                )
              ],
            )
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }



}
