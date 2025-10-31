import 'package:farmer_app/app/modules/main/account/controllers/account_controller.dart';
import 'package:get/get.dart';

import '../../main/dashboard/controllers/dashboard_controller.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(),
    );
    Get.lazyPut<DashboardController>(
      () => DashboardController(),
    );
    Get.lazyPut<AccountController>(
      () => AccountController(),
    );
  }
}
