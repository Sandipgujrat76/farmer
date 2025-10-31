import 'dart:convert';
import 'package:farmer_app/app/data/utils/url_endpoints.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../routes/app_pages.dart';
import '../../../widgets/custom_snacbar.dart';
import '../../entities/main_entity/query_request_model.dart';

class ContactMailService {
  Future<bool> sendContactMail(ContactMailRequest requestModel) async {
    var url = Uri.parse('${UrlManager.base_url}${UrlManager.api_version}${UrlManager.sendContactMail}');
    var headers = {
      'Content-Type': 'application/json',
    };

    var request = http.Request('POST', url);
    request.body = jsonEncode(requestModel.toJson());
    request.headers.addAll(headers);

    var response = await request.send();

    if (response.statusCode == 200) {
      print(await response.stream.bytesToString());
      return true;
    } else if (response.statusCode == 401) {
      CustomSnackbar.showError('Session Expired', 'Your Session Has Been Expired!');
      Get.offAllNamed(Routes.LOGIN);
      return false;
    }
    else {
      print(response.reasonPhrase);
      return false;
    }
  }
}
