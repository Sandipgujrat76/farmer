import 'package:farmer_app/app/data/utils/url_endpoints.dart';
import 'package:farmer_app/app/domain/entities/onboarding/stage4_agrodetails_request_model.dart';
import '../../../data/utils/api_manager.dart';
import '../../../data/utils/api_response_wrapper.dart';

class OnboardingServiceStage4Agrofetch {
  final ApiManager _apiManager = ApiManager();

  Future<ApiResponse<dynamic>> submitQRAgroDetails(OnboardingRequestStage4Agro request) {
    return _apiManager.post(
      url: '${UrlManager.base_url}${UrlManager.api_version}${UrlManager.onboarding}',
      body: request.toJson(),
    );
  }
}
