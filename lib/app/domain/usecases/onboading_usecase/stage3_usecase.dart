import '../../../data/utils/api_response_wrapper.dart';
import '../../entities/onboarding/stage3_request_model.dart';
import '../../services/onboarding_services/stage3_service.dart';

class SubmitPasswordUseCase {
  final OnboardingServiceStage3 service;

  SubmitPasswordUseCase(this.service);

  Future<ApiResponse<dynamic>> execute(OnboardingRequestStage3 request) {
    return service.submitPassword(request);
  }
}
