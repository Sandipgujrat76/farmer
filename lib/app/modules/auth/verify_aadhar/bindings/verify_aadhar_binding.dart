import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage5_usecase.dart';
import 'package:get/get.dart';

import '../../../../domain/services/onboarding_services/stage5_service.dart';
import '../controllers/verify_aadhar_controller.dart';

class VerifyAadharBinding extends Bindings {
  @override
  void dependencies() {
    // Lazy inject service
    Get.lazyPut<OnboardingServiceStage5>(() => OnboardingServiceStage5());

    // Lazy inject use case with dependency on service
    Get.lazyPut<SubmitAadharCase>(
            () => SubmitAadharCase(Get.find<OnboardingServiceStage5>()));

    // Finally, inject controller
    Get.lazyPut<VerifyAadharController>(() => VerifyAadharController(Get.find<SubmitAadharCase>()));
  }
}
