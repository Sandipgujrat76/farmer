import 'package:farmer_app/app/widgets/customappbar_with_no_icon.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../data/models/product_model.dart';
import '../../../../data/models/specification_model.dart';
import '../../../../data/utils/color_manager.dart';
import '../../../../widgets/product_card.dart';
import '../../../../widgets/view_search_header.dart';
import '../controllers/view_invoice_controller.dart';

class ViewInvoiceView extends GetView<ViewInvoiceController> {
  const ViewInvoiceView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: CustomAppBarWithNoIcons(title: 'My Produce'.tr),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              ViewSearchHeader(hint: 'Search Product'.tr),
              const SizedBox(height: 8),
              _buildFarmerInfoSection(),
              const SizedBox(height: 16),
              _buildProductListSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFarmerInfoSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded( // <-- add this wrapper
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Products of farmer:',
                      style: GoogleFonts.nunitoSans(fontSize: 14),
                    ),
                    Obx(() => Text(
                      '${controller.userName.value.capitalize}',
                      style: GoogleFonts.nunitoSans(
                          fontSize: 20, fontWeight: FontWeight.w900),
                    )),
                    Obx(() => Text(
                      '${controller.userAddress.value.capitalize}',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis, // prevent overflow
                      style: GoogleFonts.nunitoSans(
                          fontSize: 14, fontWeight: FontWeight.w600),
                    )),
                  ],
                ),
              ),
              const SizedBox(width: 12), // give spacing between column and button
              ElevatedButton(
                onPressed: () {
                  // your navigation logic
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.primaryDark,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "Add Produce".tr,
                  style: GoogleFonts.nunitoSans(
                      color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatBox('Approved Product', 100),
              _buildStatBox('Pending Approval', 124),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductListSection() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: ListView.builder(
          itemCount: controller.productList.length,
          itemBuilder: (context, index) {
            final item = controller.productList[index];

            final product = Product(
              name: item.productName,
              quantity: item.quantity,
              isApproved: false,
              category: '',
              subCategory: '',
              price: item.pricePerMT,
              harvestYear: 2025,
              harvestMonth: '',
              totalAmount: '${item.totalPrice}',
              dateAdded: '',
              productId: item.productId,
              specification: Specification(
                moisture: item.productSpecifications,
              ),
            );

            return ProductCard(
              product: product,
              index: index,
              key: ValueKey(product.name),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatBox(String label, double value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$value MT',
          style: GoogleFonts.nunitoSans(
              fontSize: 18,
              fontWeight: FontWeight.w900
          ),
        ),
        Text(
            label,
            style: GoogleFonts.nunitoSans(fontSize: 14)
        ),
      ],
    );
  }

}
