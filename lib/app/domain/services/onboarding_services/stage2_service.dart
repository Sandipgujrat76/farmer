
import 'package:farmer_app/app/data/utils/url_endpoints.dart';
import 'package:farmer_app/app/domain/entities/onboarding/stage2_request_model.dart';

import '../../../data/utils/api_manager.dart';
import '../../../data/utils/api_response_wrapper.dart';

class OnboardingServiceStage2 {
  final ApiManager _apiManager = ApiManager();

  Future<ApiResponse<dynamic>> submitEmailOTP(OnboardingRequestStage2 request) {
    return _apiManager.post(
      url: '${UrlManager.base_url}${UrlManager.api_version}${UrlManager.onboarding}',
      body: request.toJson(),
    );
  }
}
