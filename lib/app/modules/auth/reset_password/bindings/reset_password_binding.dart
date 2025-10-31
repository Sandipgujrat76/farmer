import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage3_usecase.dart';
import 'package:get/get.dart';

import '../../../../domain/services/onboarding_services/stage3_service.dart';
import '../controllers/reset_password_controller.dart';

class ResetPasswordBinding extends Bindings {
  @override
  void dependencies() {
    // Lazy inject service
    Get.lazyPut<OnboardingServiceStage3>(() => OnboardingServiceStage3());

    // Lazy inject use case with dependency on service
    Get.lazyPut<SubmitPasswordUseCase>(
            () => SubmitPasswordUseCase(Get.find<OnboardingServiceStage3>()));

    // Finally, inject controller
    Get.lazyPut<ResetPasswordController>(
            () => ResetPasswordController(Get.find<SubmitPasswordUseCase>()));
  }
}
