import 'package:get/get.dart';

class AMTPLProduct {
  final String ProductID;
  final String ProductName;
  final String Grade;
  RxBool isExpanded = false.obs;
  RxInt activeTabIndex = 0.obs;

  AMTPLProduct({required this.ProductID, required this.ProductName,required this.Grade});

  factory AMTPLProduct.fromJson(Map<String, dynamic> json) {
    return AMTPLProduct(
      ProductID: json['ProductID'] ?? '',
      ProductName: json['ProductName'] ?? '',
      Grade: json['Grade'] ?? '',
    );
  }

  static List<AMTPLProduct> listFromJson(List<dynamic> jsonList) {
    return jsonList.map((json) => AMTPLProduct.fromJson(json)).toList();
  }
}
