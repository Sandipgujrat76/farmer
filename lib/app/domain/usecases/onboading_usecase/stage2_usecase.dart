
import 'package:farmer_app/app/domain/entities/onboarding/stage2_request_model.dart';
import 'package:farmer_app/app/domain/services/onboarding_services/stage2_service.dart';

import '../../../data/utils/api_response_wrapper.dart';

class SubmitEmailOTPUseCase {
  final OnboardingServiceStage2 service;

  SubmitEmailOTPUseCase(this.service);

  Future<ApiResponse<dynamic>> execute(OnboardingRequestStage2 request) {
    return service.submitEmailOTP(request);
  }
}
