import '../../../data/utils/api_response_wrapper.dart';
import '../../entities/onboarding/stage10_request_model.dart';
import '../../services/onboarding_services/stage10_service.dart';

class SubmitStage {
  final OnboardingServiceStage10 service;

  SubmitStage(this.service);

  Future<ApiResponse<dynamic>> execute(OnboardingRequestStage10 request) {
    return service.submitStage(request);
  }
}
