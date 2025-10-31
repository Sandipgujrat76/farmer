import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class SuccessPageController extends GetxController {

  var title = ''.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    debugPrint('titleValue1: $title');
    var args = Get.arguments;  // Fetching arguments
    if (args != null) {
      title.value = args['coming_from'] ?? '';
      debugPrint('titleValue: $title');
    }
  }

  @override
  void onClose() {
    super.onClose();
  }

}
