import 'package:farmer_app/app/domain/services/onboarding_services/stage2_service.dart';
import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage2_usecase.dart';
import 'package:get/get.dart';

import '../controllers/add_email_otp_controller.dart';

class AddEmailOtpBinding extends Bindings {
  @override
  void dependencies() {

    // Lazy inject service
    Get.lazyPut<OnboardingServiceStage2>(() => OnboardingServiceStage2());

    // Lazy inject use case with dependency on service
    Get.lazyPut<SubmitEmailOTPUseCase>(
            () => SubmitEmailOTPUseCase(Get.find<OnboardingServiceStage2>()));

    // Finally, inject controller
    Get.lazyPut<AddEmailOtpController>(
            () => AddEmailOtpController(Get.find<SubmitEmailOTPUseCase>()));
  }
}
