import 'package:get/get.dart';

import '../../../../domain/services/onboarding_services/stage1_service.dart';
import '../../../../domain/usecases/onboading_usecase/stage1_usecase.dart';
import '../controllers/add_email_controller.dart';

class AddEmailBinding extends Bindings {
  @override
  void dependencies() {
    // Lazy inject service
    Get.lazyPut<OnboardingService>(() => OnboardingService());

    // Lazy inject use case with dependency on service
    Get.lazyPut<SubmitEmailUseCase>(
            () => SubmitEmailUseCase(Get.find<OnboardingService>()));

    // Finally, inject controller
    Get.lazyPut<AddEmailController>(
            () => AddEmailController(Get.find<SubmitEmailUseCase>()));
  }
}
