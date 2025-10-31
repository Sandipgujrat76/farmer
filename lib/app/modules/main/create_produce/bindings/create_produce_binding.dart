import 'package:get/get.dart';

import '../controllers/create_produce_controller.dart';

class CreateProduceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateProduceController>(() => CreateProduceController(),);
  }
}
