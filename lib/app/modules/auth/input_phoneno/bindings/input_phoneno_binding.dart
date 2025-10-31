import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage8_usecase.dart';
import 'package:get/get.dart';

import '../../../../domain/services/onboarding_services/stage8_service.dart';
import '../controllers/input_phoneno_controller.dart';

class InputPhonenoBinding extends Bindings {
  @override
  void dependencies() {
    // Lazy inject service
    Get.lazyPut<OnboardingServiceStage8>(() => OnboardingServiceStage8());

    // Lazy inject use case with dependency on service
    Get.lazyPut<SubmitPHONE>(
            () => SubmitPHONE(Get.find<OnboardingServiceStage8>()));

    // Finally, inject controller
    Get.lazyPut<InputPhonenoController>(() => InputPhonenoController(Get.find<SubmitPHONE>()));

  }
}
