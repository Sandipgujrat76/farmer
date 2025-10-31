import 'package:get/get.dart';

import '../controllers/complete_onboarding_controller.dart';

class CompleteOnboardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CompleteOnboardingController>(
      () => CompleteOnboardingController(),
    );
  }
}
