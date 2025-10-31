import 'package:farmer_app/app/domain/services/onboarding_services/stage9_service.dart';
import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage10_usecase.dart';
import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage9_usecase.dart';
import 'package:get/get.dart';

import '../../../../domain/services/onboarding_services/stage10_service.dart';
import '../controllers/verify_otp_controller.dart';

class VerifyOtpBinding extends Bindings {
  @override
  void dependencies() {
    // Lazy inject service
    Get.lazyPut<OnboardingServiceStage9>(() => OnboardingServiceStage9());
    Get.lazyPut<OnboardingServiceStage10>(() => OnboardingServiceStage10());

    // Lazy inject use case with dependency on service
    Get.lazyPut<SubmitPHONEOTP>(
            () => SubmitPHONEOTP(Get.find<OnboardingServiceStage9>()));
    Get.lazyPut<SubmitStage>(
            () => SubmitStage(Get.find<OnboardingServiceStage10>()));

    // Finally, inject controller
    Get.lazyPut<VerifyOtpController>(
            () => VerifyOtpController(Get.find<SubmitPHONEOTP>(),Get.find<SubmitStage>()));

  }
}
