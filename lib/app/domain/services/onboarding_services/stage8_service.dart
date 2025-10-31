import 'package:farmer_app/app/data/utils/url_endpoints.dart';
import '../../../data/utils/api_manager.dart';
import '../../../data/utils/api_response_wrapper.dart';
import '../../entities/onboarding/stage8_request_model.dart';

class OnboardingServiceStage8 {
  final ApiManager _apiManager = ApiManager();

  Future<ApiResponse<dynamic>> submitPhone(OnboardingRequestStage8 request) {
    return _apiManager.post(
      url: '${UrlManager.base_url}${UrlManager.api_version}${UrlManager.onboarding}',
      body: request.toJson(),
    );
  }
}
