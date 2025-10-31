import 'package:farmer_app/app/data/models/specification_model.dart';
import 'package:get/get.dart';

class Product {
  Specification specification;
  final String name;
  final double quantity;
  final bool isApproved;
  final String category;
  final String subCategory;
  final double price;
  final int harvestYear;
  final String harvestMonth;
  final String totalAmount;
  final String dateAdded;
  final String productId;

  RxBool isExpanded = false.obs;
  RxInt activeTabIndex = 0.obs;

  // 🔥 Add this for rejection reason visibility toggle
  RxBool isRejecting = false.obs;

  Product({
    required this.specification,
    required this.name,
    required this.quantity,
    required this.isApproved,
    required this.category,
    required this.subCategory,
    required this.price,
    required this.harvestYear,
    required this.harvestMonth,
    required this.totalAmount,
    required this.dateAdded,
    required this.productId,
  });
}