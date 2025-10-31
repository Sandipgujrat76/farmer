import 'package:farmer_app/app/modules/main/account/controllers/account_controller.dart';
import 'package:get/get.dart';

import '../controllers/contact_us_controller.dart';

class ContactUsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AccountController>(
      () => AccountController(),
    );
  }
}
