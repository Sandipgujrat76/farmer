import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/models/farmer_details_model.dart';
import '../../../../data/utils/crud_manager.dart';

class ViewInvoiceController extends GetxController {
  final userName =''.obs;
  final userAddress =''.obs;

  late final FarmerDetailsProductModel productModel;
  final List<FarmerDetailsProductModel> productList = [];

  final searchController = TextEditingController();
  final searchFocusNode = FocusNode();
  final isFocused = true.obs;

  //late stt.SpeechToText _speech;
  var isListening = false.obs;
  var product = ''.obs;


  final isFilterSelected = false.obs;
  final isSortSelected = false.obs;
  final selectedAction = ''.obs; // 'filter' or 'sort'

  RxString productId = ''.obs;
  RxString searchQuery = ''.obs;
  RxInt expandedIndex = (-1).obs;
  final comingFrom=''.obs;

  // Dropdown values
  var joined = ''.obs;
  var village = ''.obs;
  var pendingApproval = ''.obs;

  // Range values
  var holdingAreaStart = 0.0.obs;
  var holdingAreaEnd = 100.0.obs;
  var productQtyStart = 0.0.obs;
  var productQtyEnd = 500.0.obs;

  // Expansion toggles
  var isJoinedExpanded = false.obs;
  var isVillageExpanded = false.obs;
  var isProductExpanded = false.obs;
  var isHoldingAreaExpanded = false.obs;
  var isPendingApprovalExpanded = false.obs;
  var isProductQtyExpanded = false.obs;
  final joinedStartDate = Rxn<DateTime>();
  final joinedEndDate = Rxn<DateTime>();

  final RxString selectedSort = ''.obs;

  final searchFarmerController = TextEditingController();
  final searchFarmerFocusNode = FocusNode();
  final isFarmerFocused = false.obs;


  void resetSort() {
    selectedSort.value = '';
  }

  void toggleExpand(int index) {
    expandedIndex.value = expandedIndex.value == index ? -1 : index;
  }

  void reset() {
    selectedAction.value = '';
    joined.value = '';
    village.value = '';
    pendingApproval.value = '';
    holdingAreaStart.value = 0.0;
    holdingAreaEnd.value = 100.0;
    productQtyStart.value = 0.0;
    productQtyEnd.value = 500.0;

    isJoinedExpanded.value = false;
    isVillageExpanded.value = false;
    isProductExpanded.value = false;
    isHoldingAreaExpanded.value = false;
    isPendingApprovalExpanded.value = false;
    isProductQtyExpanded.value = false;
    searchQuery.value = '';
    joinedStartDate.value = null;
    joinedEndDate.value = null;
    searchController.clear();
    //fetchItems(farmerEmail.value);
  }


  @override
  void onInit() {
    super.onInit();
    // productModel = FarmerDetailsProductModel(
    //   productId: 'P12345',
    //   productName: 'Wheat',
    //   grade: 'A',
    //   quantity: 1000.0,
    //   price: 25000.0,
    //   currency: 'INR',
    //   pricePerMT: 25.0,
    //   totalPrice: 25000000.0,
    //   productSpecifications: 'Moisture <12%, No foreign material',
    // );

    productList.addAll([
      FarmerDetailsProductModel(
        productId: 'P12345',
        productName: 'Wheat',
        grade: 'A',
        quantity: 1000.0,
        price: 25000.0,
        currency: 'INR',
        pricePerMT: 25.0,
        totalPrice: 25000000.0,
        productSpecifications: 'Moisture <12%, No foreign material',
      ),
      FarmerDetailsProductModel(
        productId: 'P12346',
        productName: 'Corn',
        grade: 'B',
        quantity: 800.0,
        price: 20000.0,
        currency: 'INR',
        pricePerMT: 22.0,
        totalPrice: 17600000.0,
        productSpecifications: 'Clean, Less than 14% moisture',
      ),
      FarmerDetailsProductModel(
        productId: 'P12347',
        productName: 'Rice',
        grade: 'Premium',
        quantity: 1200.0,
        price: 30000.0,
        currency: 'INR',
        pricePerMT: 30.0,
        totalPrice: 36000000.0,
        productSpecifications: 'Polished, No foreign particles',
      ),
    ]);
  }

  @override
  Future<void> onReady() async {
    super.onReady();
    final user = await CrudManager.getUser();
    if (user != null) {
      print('userDetails: $user');
      userName.value=user['name'];
      var address1="${user['Address1']}".trim();
      userAddress.value="${address1} ${user['Address2']} ${user['State']}";
      var email= await CrudManager.getEmail();
    }
  }

  @override
  void onClose() {
    super.onClose();
  }

}
