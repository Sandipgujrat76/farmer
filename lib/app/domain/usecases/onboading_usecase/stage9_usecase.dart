import '../../../data/utils/api_response_wrapper.dart';
import '../../entities/onboarding/stage9_request_model.dart';
import '../../services/onboarding_services/stage9_service.dart';

class SubmitPHONEOTP {
  final OnboardingServiceStage9 service;

  SubmitPHONEOTP(this.service);

  Future<ApiResponse<dynamic>> execute(OnboardingRequestStage9 request) {
    return service.submitPhoneOTP(request);
  }
}
