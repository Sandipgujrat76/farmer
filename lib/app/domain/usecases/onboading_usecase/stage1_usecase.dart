
import '../../../data/utils/api_response_wrapper.dart';
import '../../entities/onboarding/stage1_request_model.dart';
import '../../services/onboarding_services/stage1_service.dart';

class SubmitEmailUseCase {
  final OnboardingService service;

  SubmitEmailUseCase(this.service);

  Future<ApiResponse<dynamic>> execute(OnboardingRequest request) {
    return service.submitEmail(request);
  }
}
