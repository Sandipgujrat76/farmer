import 'package:farmer_app/app/modules/main/create_produce/controllers/create_produce_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../data/utils/color_manager.dart';

class DateDisplay extends StatelessWidget {
  final String label;
  final RxString dateRx;

  const DateDisplay({
    super.key,
    required this.label,
    required this.dateRx,
  });

  void _pickDate(BuildContext context) async {
    final controller = Get.find<CreateProduceController>();
    final today = DateTime.now();
    final initialDate = DateTime.tryParse(dateRx.value) ?? today;

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate.isBefore(today) ? today : initialDate,
      firstDate: today, // This disables all dates before today
      lastDate: DateTime(today.year + 10), // Allow dates up to 10 years in future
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
                foregroundColor: ColorManager.primary, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      dateRx.value = DateFormat('yyyy-MM-dd').format(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.nunitoSans(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: ColorManager.boldBlack,
            ),
          ),
          const SizedBox(height: 8),
          Obx(() => GestureDetector(
            onTap: () => _pickDate(context),
            child: Container(
              width: Get.width,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: isDark ? ColorManager.boldBlack : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ColorManager.grey),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 3)],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    dateRx.value,
                    style: GoogleFonts.nunitoSans(
                      fontSize: 14,
                      color: ColorManager.boldBlack,
                    ),
                  ),
                  Icon(
                    Icons.calendar_today,
                    size: 20,
                    color: ColorManager.primary,
                  ),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}