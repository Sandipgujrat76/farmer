import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/models/amtpl_product_model.dart';
import '../../../../data/useCase/get_products_use_case.dart';
import '../../../../data/utils/crud_manager.dart';
import '../../../../widgets/custom_snacbar.dart';

class CreateProduceController extends GetxController {

  RxString selectedCategory = ''.obs;
  RxString selectedSubCategory = ''.obs;
  RxString selectedYear = ''.obs;
  RxString selectedMonth = ''.obs;
  RxString selectedDate = ''.obs;
  RxString totalAmount = ''.obs;
  RxString productName = ''.obs;
  RxString dateAdded = ''.obs;
  RxString id = ''.obs;
  var selectedProduct=''.obs;
  var selectedPayment=''.obs;
  var selectedProductId=''.obs;
  var productId=''.obs;
  var productGrade=''.obs;
  var userEmailId=''.obs;
  final harvestDate=''.obs;

  TextEditingController proTypeController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController currencyController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController specificationController = TextEditingController();

  RxInt activeTabIndex = 0.obs;
  //Grains (Human Feed), Grains (Non Human Feed),Pulses, Oilseed, Vegetables
  List<String> productCategories = ['Grains (Human Feed)', 'Grains (Non Human Feed)', 'Pulses','Oilseed','Vegetables'];
  List<String> subCategories = ['Gobindo Bhog', 'IR64', 'Basmati'];
  List<String> years = List.generate(10, (i) => (2025 - i).toString());
  List<String> months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];

  void setActiveTab(int index) {
    activeTabIndex.value = index;
  }

  void setCategory(String? value) {
    selectedCategory.value = value ?? '';
    debugPrint('selectedDrop: $value');
  }

  void setSubCategory(String? value) {
    selectedSubCategory.value = value ?? '';
  }

  void setHarvestYear(String? value) {
    selectedYear.value = value ?? '';
  }

  void setHarvestMonth(String? value) {
    selectedMonth.value = value ?? '';
  }

  void calculateTotal() {
    double quantity = double.tryParse(quantityController.text) ?? 0;
    double price = double.tryParse(priceController.text) ?? 0;
    totalAmount.value = (quantity * price).toStringAsFixed(2);
  }

  void setDate(String value) {
    dateAdded.value = value;
  }

  void saveProduce() {
    // for (int i = 0; i < addProductController.products.length; i++) {
    //   if (addProductController.products[i].Grade == proTypeController.text) {
    //     //selectedProduct.value = addProductController.products[i].ProductName;
    //     //selectedProductId.value = id.value;
    //     debugPrint('proName: ${selectedProduct.value}');
    //   }
    // }

    const Map<String, String> monthNumbers = {
      'January': '01',
      'February': '02',
      'March': '03',
      'April': '04',
      'May': '05',
      'June': '06',
      'July': '07',
      'August': '08',
      'September': '09',
      'October': '10',
      'November': '11',
      'December': '12',
    };

    String padTwoDigits(int n) => n.toString().padLeft(2, '0');
    String completeString = '${selectedYear.value}-${monthNumbers[selectedMonth.value]}-${padTwoDigits(int.parse(selectedDate.value))} 00:00:00';
    harvestDate.value=completeString;
    debugPrint("completeString: $completeString");

    final missingFields = <String, bool>{
      "Please select a product category.".tr: selectedCategory.value.isEmpty,
      "Please select a valid harvest year and month.".tr: selectedYear.isEmpty || selectedMonth.isEmpty,
      "Product ID is missing.".tr: id.value.isEmpty,
      "Farmer email is missing.".tr: userEmailId.value.isEmpty,
      "Please select a product.".tr: productName.value.isEmpty,
      "Please select a payment method.".tr: selectedPayment.value.isEmpty,
      "Please enter product grade.".tr: proTypeController.text.isEmpty,
      "Please select an expiry date.".tr: dateAdded.value.isEmpty,
      "Please enter quantity.".tr: quantityController.text.trim().isEmpty,
      "Please enter price per MT.".tr: priceController.text.trim().isEmpty,
      "Please enter product specifications.".tr: specificationController.text.trim().isEmpty,
    };

    for (final entry in missingFields.entries) {
      if (entry.value) {
        CustomSnackbar.showError("Missing Field", entry.key);
        return;
      }
    }

  }

  var farmerName = ''.obs;
  var village = ''.obs;
  var farmerEmail = ''.obs;
  var isLoading = false.obs;

  RxString responseMessage = ''.obs;
  final allProducts = [].obs;
  final filteredProducts = [].obs;
  final products = <AMTPLProduct>[].obs;
  int _page = 0;
  final int _limit = 10;
  final int _productlimit = 50;
  bool _hasMore = true;
  final error = ''.obs;
  final isMoreLoading = false.obs;
  String token = '';
  Timer? _debounce;
  final GetProductsUseCase _getProductsUseCase = GetProductsUseCase();


  @override
  void onInit() {
    super.onInit();
  }

  @override
  Future<void> onReady() async {
    super.onReady();
    final user = await CrudManager.getUser();
    if (user != null) {
      print('userDetails: $user');
      farmerName.value=user['name'];
      var address1="${user['Address1']}".trim();
      village.value="${address1} ${user['Address2']} ${user['State']}";
      var email= await CrudManager.getEmail();
    }
    loadProducts();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void calculateTotalAmount() {
    final quantity = double.tryParse(quantityController.text) ?? 0;
    final price = double.tryParse(priceController.text) ?? 0;
    final total = quantity * price;
    amountController.text = total.toStringAsFixed(2);
  }

  void loadProducts({bool loadMore = false}) async {
    debugPrint('enter1=======>');
    if (loadMore) {
      if (!_hasMore || isMoreLoading.value) return;
      isMoreLoading.value = true;
      debugPrint('enter2=======>');

    } else {
      _page = 0;
      _hasMore = true;
      isLoading.value = true;
      products.clear();
      debugPrint('enter3=======>');
    }

    try {
      debugPrint('ente41=======>');
      final result = await _getProductsUseCase(page: _page, limit: _productlimit);
      if (result.length < _limit) _hasMore = false;
      products.addAll(result);
      debugPrint('listOfProducts: ${products[0].ProductName}');
      _page++;
    } catch (e) {
      debugPrint('enter6=======> $e');
      error.value = e.toString();
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
    }
  }

}
