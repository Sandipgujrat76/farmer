import 'package:farmer_app/app/domain/entities/onboarding/stage4_agrodetails_request_model.dart';
import 'package:farmer_app/app/domain/services/onboarding_services/stage4_agrofetch_service.dart';
import '../../../data/utils/api_response_wrapper.dart';

class FetchAgroQRCase {
  final OnboardingServiceStage4Agrofetch service;

  FetchAgroQRCase(this.service);

  Future<ApiResponse<dynamic>> execute(OnboardingRequestStage4Agro request) {
    return service.submitQRAgroDetails(request);
  }
}
