import '../../../data/utils/api_response_wrapper.dart';
import '../../entities/onboarding/stage6_request_model.dart';
import '../../services/onboarding_services/stage6_service.dart';

class SubmitAadharOTP {
  final OnboardingServiceStage6 service;

  SubmitAadharOTP(this.service);

  Future<ApiResponse<dynamic>> execute(OnboardingRequestStage6 request) {
    return service.submitAadharOTP(request);
  }
}
