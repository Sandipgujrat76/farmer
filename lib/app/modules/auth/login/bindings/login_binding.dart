import 'package:get/get.dart';
import '../../../../domain/usecases/auth_usecases/login_usecase.dart';
import '../controllers/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginUseCase());
    Get.lazyPut<LoginController>(() => LoginController(Get.find<LoginUseCase>()),);
  }
}
