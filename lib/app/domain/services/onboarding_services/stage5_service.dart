import 'package:farmer_app/app/data/utils/url_endpoints.dart';
import '../../../data/utils/api_manager.dart';
import '../../../data/utils/api_response_wrapper.dart';
import '../../entities/onboarding/stage5_request_model.dart';

class OnboardingServiceStage5 {
  final ApiManager _apiManager = ApiManager();

  Future<ApiResponse<dynamic>> submitAadhar(OnboardingRequestStage5 request) {
    return _apiManager.post(
      url: '${UrlManager.base_url}${UrlManager.api_version}${UrlManager.onboarding}',
      body: request.toJson(),
    );
  }
}
