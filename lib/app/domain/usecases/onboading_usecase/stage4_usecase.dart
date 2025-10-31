import '../../../data/utils/api_response_wrapper.dart';
import '../../entities/onboarding/stage4_request_model.dart';
import '../../services/onboarding_services/stage4_service.dart';

class SubmitQRCase {
  final OnboardingServiceStage4 service;

  SubmitQRCase(this.service);

  Future<ApiResponse<dynamic>> execute(OnboardingRequestStage4 request) {
    return service.submitQR(request);
  }
}
