import '../../../data/utils/api_response_wrapper.dart';
import '../../entities/onboarding/stage5_request_model.dart';
import '../../services/onboarding_services/stage5_service.dart';

class SubmitAadharCase {
  final OnboardingServiceStage5 service;

  SubmitAadharCase(this.service);

  Future<ApiResponse<dynamic>> execute(OnboardingRequestStage5 request) {
    return service.submitAadhar(request);
  }
}
