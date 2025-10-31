import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage6_usecase.dart';
import 'package:get/get.dart';

import '../../../../domain/services/onboarding_services/stage6_service.dart';
import '../controllers/aadhar_otp_controller.dart';

class AadharOtpBinding extends Bindings {
  @override
  void dependencies() {
    // Lazy inject service
    Get.lazyPut<OnboardingServiceStage6>(() => OnboardingServiceStage6());

    // Lazy inject use case with dependency on service
    Get.lazyPut<SubmitAadharOTP>(
            () => SubmitAadharOTP(Get.find<OnboardingServiceStage6>()));

    // Finally, inject controller
    Get.lazyPut<AadharOtpController>(() => AadharOtpController(Get.find<SubmitAadharOTP>()));

  }
}
