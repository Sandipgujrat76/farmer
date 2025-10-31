import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/models/product_model.dart';
import '../data/models/specification_model.dart';
import '../data/utils/color_manager.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final int index;

  const ProductCard({super.key, required this.product,required this.index});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Obx(()=>Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? ColorManager.boldBlack : ColorManager.background,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: InkWell(
        onTap: () => product.isExpanded!.toggle(),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        text: '${product.name} ',
                        style: GoogleFonts.nunitoSans(
                            fontWeight: FontWeight.w600, color: Colors.black),
                        children: [
                          TextSpan(
                              text: '(${product.quantity} MT)',
                              style: GoogleFonts.nunitoSans(fontWeight: FontWeight.w600)),
                          if (!product.isApproved)
                            TextSpan(
                              text: '  Pending Approval',
                              style: GoogleFonts.nunitoSans(
                                  color: Colors.red,
                                  fontWeight: FontWeight.w700),
                            )
                        ],
                      ),
                    ),
                  ),
                  Icon(product.isExpanded!.value
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down)
                ],
              ),
              // if (product.isExpanded!.value)
              //   const Padding(
              //     padding: EdgeInsets.only(top: 8.0),
              //     child: Text('Additional product details here...'),
              //   )

              if (product.isExpanded!.value) _buildExpandedContent(product,product.specification),
              // if (product.isExpanded!.value)
              //   const Padding(
              //     padding: EdgeInsets.only(top: 8.0),
              //     child: Text('Additional product details here...'),
              //   )
            ],
          ),
        ),
      ),
    ));
    /*return Obx(() => Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? ColorManager.boldBlack : ColorManager.background,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: InkWell(
        onTap: () => product.isExpanded!.toggle(),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        text: '${product.name} ',
                        style: GoogleFonts.nunitoSans(
                            fontWeight: FontWeight.w600, color: Colors.black),
                        children: [
                          TextSpan(
                              text: '(${product.quantity} MT)',
                              style: GoogleFonts.nunitoSans(fontWeight: FontWeight.w600)),
                          if (!product.isApproved)
                            TextSpan(
                              text: '  Pending Approval',
                              style: GoogleFonts.nunitoSans(
                                  color: Colors.red,
                                  fontWeight: FontWeight.w700),
                            )
                        ],
                      ),
                    ),
                  ),
                  Icon(product.isExpanded!.value
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down)
                ],
              ),
              // if (product.isExpanded!.value)
              //   const Padding(
              //     padding: EdgeInsets.only(top: 8.0),
              //     child: Text('Additional product details here...'),
              //   )

              if (product.isExpanded!.value && index==0) _buildExpandedContent(product,product.specification),
              if (product.isExpanded!.value && index!=0)
                  const Padding(
                      padding: EdgeInsets.only(top: 8.0),
                      child: Text('Additional product details here...'),
                    )
            ],
          ),
        ),
      ),
    ));*/
  }

  Widget _buildExpandedContent(Product product,Specification specication) {
    final TextEditingController _rejectionController = TextEditingController();

    return Obx(() => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),

        // Tabs
        Row(
          children: [
            _buildTab("General Info", 0, product),
            const SizedBox(width: 12),
            _buildTab("Specifications", 1, product),
          ],
        ),

        const SizedBox(height: 12),

        // Tab Content
        if (product.activeTabIndex.value == 0)
          _buildGeneralInfo(product)
        else
          _buildSpecificationInfo(product.specification),

        const SizedBox(height: 12),

        // Rejection TextField UI
        if (product.isRejecting.value)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: ColorManager.primaryDark),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Stack(
                  children: [
                    TextFormField(
                      controller: _rejectionController,
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText: "Add rejection reason",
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
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Icon(Icons.mic, color: Colors.grey[600]),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  spacing: 16,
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
                        product.isRejecting.value = false;
                        _rejectionController.clear();
                      },
                      child: Text("Cancel",style: GoogleFonts.nunitoSans(color: Colors.white),),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorManager.primaryDark,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        final reason = _rejectionController.text;
                        if (reason.isNotEmpty) {
                          // Save or process the reason
                          product.isRejecting.value = false;
                          print("Rejected with reason: $reason");
                        }
                      },
                      child:  Text("Ok", style: GoogleFonts.nunitoSans(color: Colors.white),),
                    ),
                  ],
                ),
              ],
            ),
          )
        else
          Row(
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
                  product.isRejecting.value = true;
                },
                child: Text("Reject",
                    style: GoogleFonts.nunitoSans(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w700)),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.primaryDark,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // Approve action
                },
                child: Text("Approve",
                    style: GoogleFonts.nunitoSans(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w700)),
              ),
            ],
          ),

        const SizedBox(height: 12),
      ],
    ));
  }



  Widget _buildTab(String label, int index, Product product) {
    bool isActive = product.activeTabIndex.value == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => product.activeTabIndex.value = index,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
              color: isActive ? ColorManager.primaryDark : Colors.white,
              border: Border.all(color: ColorManager.primaryDark),
              borderRadius: BorderRadius.circular(8)),
          child: Center(
              child: Text(label,
                  style: GoogleFonts.nunitoSans(
                      color: isActive ? Colors.white : ColorManager.primaryDark,
                      fontWeight: FontWeight.w600))),
        ),
      ),
    );
  }

  Widget _buildGeneralInfo(Product product) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextRow("Category", product.category),
        _buildTextRow("Product", product.name),
        _buildTextRow("Product Type", product.subCategory),
        _buildTextRow("Quantity (MT)", "${product.quantity}"),
        _buildTextRow("Price Rs. / MT", "Rs. ${product.price}"),
        _buildTextRow("Harvest Year", product.harvestYear.toString()),
        _buildTextRow("Harvest Month", product.harvestMonth),
        _buildTextRow("Total Amount", "Rs. ${product.totalAmount}"),
        _buildTextRow("Date Added", product.dateAdded),
      ],
    );
  }

  Widget _buildSpecificationInfo(Specification specification) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSpecificationTextRow("${specification.moisture}"),
        // _buildTextRow("Broken Rice", "${specification.brokenRice}"),
        // _buildTextRow("Foreign Material", "${specification.foreignMaterial}"),
        // _buildTextRow("Yellow Kernels", specification.yellowKernels),
        // _buildTextRow("Damaged Kernels", specification.damagedKernels),
        // _buildTextRow("Quality", specification.quality),
        // _buildTextRow("Paddy", specification.paddy),
      ],
    );
  }


  Widget _buildTextRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: RichText(
        text: TextSpan(
          style: GoogleFonts.nunitoSans(fontSize: 14, color: Colors.black),
          children: [
            TextSpan(text: "$label: "),
            TextSpan(
              text: value,
              style:  GoogleFonts.nunitoSans(fontWeight: FontWeight.w600), // Customize as needed
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecificationTextRow(String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Text(
        "$value",
        style:GoogleFonts.nunitoSans(fontSize: 14),
      ),
    );
  }

}