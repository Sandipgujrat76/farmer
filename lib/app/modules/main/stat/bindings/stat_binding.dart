import 'package:get/get.dart';

import '../controllers/stat_controller.dart';

class StatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StatController>(
      () => StatController(),
    );
  }
}
