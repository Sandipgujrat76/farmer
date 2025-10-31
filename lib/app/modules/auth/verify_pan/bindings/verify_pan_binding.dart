import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage7_usecase.dart';
import 'package:get/get.dart';

import '../../../../domain/services/onboarding_services/stage7_service.dart';
import '../controllers/verify_pan_controller.dart';

class VerifyPanBinding extends Bindings {
  @override
  void dependencies() {
    // Lazy inject service
    Get.lazyPut<OnboardingServiceStage7>(() => OnboardingServiceStage7());

    // Lazy inject use case with dependency on service
    Get.lazyPut<SubmitPAN>(
            () => SubmitPAN(Get.find<OnboardingServiceStage7>()));

    // Finally, inject controller
    Get.lazyPut<VerifyPanController>(() => VerifyPanController(Get.find<SubmitPAN>()));

  }
}
