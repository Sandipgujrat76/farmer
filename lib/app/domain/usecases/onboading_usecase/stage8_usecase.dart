import '../../../data/utils/api_response_wrapper.dart';
import '../../entities/onboarding/stage8_request_model.dart';
import '../../services/onboarding_services/stage8_service.dart';

class SubmitPHONE {
  final OnboardingServiceStage8 service;

  SubmitPHONE(this.service);

  Future<ApiResponse<dynamic>> execute(OnboardingRequestStage8 request) {
    return service.submitPhone(request);
  }
}
