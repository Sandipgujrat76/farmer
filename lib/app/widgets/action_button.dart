import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/utils/color_manager.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onSave;

  const ActionButtons({
    super.key,
    required this.onCancel,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          OutlinedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.error,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: onCancel,
              child: Text("Cancel".tr,style: GoogleFonts.nunitoSans(color: Colors.white,fontSize: 14,fontWeight: FontWeight.w700))
          ),
          const SizedBox(width: 12),
          ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primaryDark,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: onSave,
              child: Text("Save".tr,style: GoogleFonts.nunitoSans(color: Colors.white,fontSize: 14,fontWeight: FontWeight.w700))
          ),
        ],
      ),
    );
  }
}
