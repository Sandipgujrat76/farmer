import 'package:farmer_app/app/domain/services/onboarding_services/stage4_agrofetch_service.dart';
import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage4_agro_usecase.dart';
import 'package:farmer_app/app/domain/usecases/onboading_usecase/stage4_usecase.dart';
import 'package:get/get.dart';

import '../../../../domain/services/onboarding_services/stage4_service.dart';
import '../controllers/scan_qr_controller.dart';

class ScanQrBinding extends Bindings {
  @override
  void dependencies() {
    // Lazy inject service
    Get.lazyPut<OnboardingServiceStage4>(() => OnboardingServiceStage4());

    Get.lazyPut<OnboardingServiceStage4Agrofetch>(() => OnboardingServiceStage4Agrofetch());

    // Lazy inject use case with dependency on service
    Get.lazyPut<SubmitQRCase>(
            () => SubmitQRCase(Get.find<OnboardingServiceStage4>()));

    Get.lazyPut<FetchAgroQRCase>(
            () => FetchAgroQRCase(Get.find<OnboardingServiceStage4Agrofetch>()));

    // Finally, inject controller
    Get.lazyPut<ScanQrController>(() => ScanQrController(Get.find<SubmitQRCase>(),Get.find<FetchAgroQRCase>()));

  }
}
