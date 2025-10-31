import 'package:farmer_app/app/data/utils/url_endpoints.dart';
import '../../../data/utils/api_manager.dart';
import '../../../data/utils/api_response_wrapper.dart';
import '../../entities/onboarding/stage6_request_model.dart';

class OnboardingServiceStage6 {
  final ApiManager _apiManager = ApiManager();

  Future<ApiResponse<dynamic>> submitAadharOTP(OnboardingRequestStage6 request) {
    return _apiManager.post(
      url: '${UrlManager.base_url}${UrlManager.api_version}${UrlManager.onboarding}',
      body: request.toJson(),
    );
  }
}
