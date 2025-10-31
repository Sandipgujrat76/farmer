import '../../../data/utils/api_response_wrapper.dart';
import '../../entities/onboarding/stage7_request_model.dart';
import '../../services/onboarding_services/stage7_service.dart';

class SubmitPAN {
  final OnboardingServiceStage7 service;

  SubmitPAN(this.service);

  Future<ApiResponse<dynamic>> execute(OnboardingRequestStage7 request) {
    return service.submitPan(request);
  }
}
