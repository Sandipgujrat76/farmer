import 'package:farmer_app/app/data/utils/color_manager.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../routes/app_pages.dart';
import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_DashboardItem> items = [
      _DashboardItem(Icons.add_box_outlined, 'Add Produce'),
      _DashboardItem(Icons.receipt_long_outlined, 'Orders'),
      _DashboardItem(Icons.description_outlined, 'Invoices'),
      _DashboardItem(Icons.account_balance_outlined, 'Bank Account'),
      _DashboardItem(Icons.local_florist_outlined, 'My Produce'),
      _DashboardItem(Icons.support_agent_outlined, 'Help & Support'),
    ];

    return Scaffold(
      backgroundColor: ColorManager.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(() => Text(
                'Welcome, ${controller.userName.value.capitalize}!',
                style: GoogleFonts.nunitoSans(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: ColorManager.boldBlack,
                ),
              )),
              const SizedBox(height: 24),

              // Grid buttons
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1,
                  children: items.map((item) {
                    return GestureDetector(
                      onTap: () {
                        controller.onTileTap(item.label);
                        if (item.label == 'Add Produce') {
                          Get.toNamed(Routes.CREATE_PRODUCE);
                        } else if (item.label == 'My Produce') {
                          Get.toNamed(Routes.VIEW_INVOICE);
                        }
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            )
                          ],
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: ColorManager.primary.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(item.icon, size: 32, color: ColorManager.primary),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              item.label,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.nunitoSans(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: ColorManager.boldBlack,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardItem {
  final IconData icon;
  final String label;

  _DashboardItem(this.icon, this.label);
}


