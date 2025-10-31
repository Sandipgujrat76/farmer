// import '../repositories/login_repository.dart';
//
// class LoginUseCase {
//   final LoginRepository repository;
//
//   LoginUseCase(this.repository);
//
//   Future<bool> execute(String email, String password) {
//     return repository.auth_services(email, password);
//   }
//
// }

import 'dart:convert';
import 'package:farmer_app/app/data/utils/crud_manager.dart';
import 'package:farmer_app/app/data/utils/url_endpoints.dart';
import 'package:http/http.dart' as http;

import '../../../data/utils/token_manager.dart';
import '../../../widgets/show_bottomsheet.dart';

class LoginUseCase {

  Future<bool> execute(String email, String password) async {
    final headers = {
      'Content-Type': 'application/json',
    };

    final request = http.Request(
      'POST',
      Uri.parse('${UrlManager.base_url}${UrlManager.api_version}${UrlManager.login}'),
    );

    request.body = json.encode({
      "AuthParameters": {
        "USERNAME": email,
        "PASSWORD": password
      },
    });

    request.headers.addAll(headers);

    try {
      final response = await request.send();

      if (response.statusCode == 200) {
        final responseBody = await response.stream.bytesToString();
        final Map<String, dynamic> data = json.decode(responseBody);

        final String token = data["AuthenticationResult"]["AccessToken"];
        final String re_token = data["AuthenticationResult"]["RefreshToken"];
        final int expiresIn = data["AuthenticationResult"]["ExpiresIn"];
        final String tokenType = data["AuthenticationResult"]["TokenType"];

        await TokenManager.saveToken(
          token: token,
          tokenType: tokenType,
          expiresIn: expiresIn,
        );

        await TokenManager.setRefreshToken(re_token);
        await CrudManager.saveStage(data['UserStage']);

        print("Token saved successfully");
        return true;
      } else {
        final responseBody = await response.stream.bytesToString();
        final Map<String, dynamic> data = json.decode(responseBody);
        showLoginErrorBottomSheet(response.statusCode,'${data['message']}');
        print("Login failed: ${response.reasonPhrase}");
        return false;
      }
    } catch (e) {
      print("Exception during auth_services: $e");
      return false;
    }
  }
}
