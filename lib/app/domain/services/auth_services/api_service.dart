import 'dart:convert';
import 'package:farmer_app/app/data/utils/url_endpoints.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../data/utils/connectivity_plus.dart';
import '../../../data/utils/token_manager.dart';
import '../../../widgets/show_bottomsheet.dart';

class ApiService extends GetxService {
  static final ConnectivityController _connectivityController = Get.find<ConnectivityController>();

  // General GET request with retry logic
  static Future<http.Response?> get(String endpoint) async {
    if (!_connectivityController.isConnected.value) {
      _connectivityController.showNoInternetDialog();
      return null;
    }

    final token = await TokenManager.getToken();
    final uri = Uri.parse('${UrlManager.base_url}${UrlManager.api_version}$endpoint');
    try {
      final response = await http.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return response;
      } else if (response.statusCode == 401) {
        return await _retryRequestAfterRefresh(() => get(endpoint));
      } else {
        _handleError(response);
        return null;
      }
    } catch (e) {
      print("GET Exception: $e");
      return null;
    }
  }

  // GET with body and retry mechanism
  static Future<http.Response?> getWithBody(String endpoint, Map<String, dynamic> data) async {
    if (!_connectivityController.isConnected.value) {
      _connectivityController.showNoInternetDialog();
      return null;
    }

    final token = await TokenManager.getToken();
    final re_token = await TokenManager.getRefreshToken();
    debugPrint('RefreshToken: $re_token');
    final uri = Uri.parse('${UrlManager.base_url}${UrlManager.api_version}$endpoint');

    try {
      var request = http.Request('GET', uri);
      request.headers.addAll({
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      });
      request.body = json.encode(data);

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        return response;
      } else if (response.statusCode == 401) {
        return await _retryRequestAfterRefresh(() => getWithBody(endpoint, data));
      } else {
        _handleError(response);
        return null;
      }
    } catch (e) {
      print("GET with body Exception: $e");
      return null;
    }
  }

  static Future<http.Response?> getWithBodyForUser(String endpoint, Map<String, dynamic> data) async {
    if (!_connectivityController.isConnected.value) {
      _connectivityController.showNoInternetDialog();
      return null;
    }

    final token = await TokenManager.getToken();
    final re_token = await TokenManager.getRefreshToken();
    debugPrint('RefreshToken: $re_token');
    final uri = Uri.parse('${UrlManager.base_url}${UrlManager.api_version}$endpoint');

    try {
      var request = http.Request('GET', uri);
      request.headers.addAll({
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      });
      request.body = json.encode(data);

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        return response;
      }
      else if (response.statusCode == 400) {
        return response;
      }
      else if (response.statusCode == 401) {
        return await _retryRequestAfterRefresh(() => getWithBody(endpoint, data));
      }
    } catch (e) {
      print("GET with body Exception: $e");
      return null;
    }
  }

  // POST request with retry mechanism
  static Future<http.Response?> post(String endpoint, Map<String, dynamic> body) async {
    if (!_connectivityController.isConnected.value) {
      _connectivityController.showNoInternetDialog();
      return null;
    }

    final token = await TokenManager.getToken();
    final uri = Uri.parse('${UrlManager.base_url}${UrlManager.api_version}$endpoint');

    try {
      final response = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        return response;
      } else if (response.statusCode == 401) {
        return await _retryRequestAfterRefresh(() => post(endpoint, body));
      } else {
        _handleError(response);
        return null;
      }
    } catch (e) {
      print("POST Exception: $e");
      return null;
    }
  }

  // Error handler for different status codes
  static void _handleError(http.Response response) {
    switch (response.statusCode) {
      case 400:
        showLoginErrorBottomSheet(400, "Bad Request: ${response.body}");
        break;
      case 401:
        showLoginErrorBottomSheet(401, "Unauthorized: ${response.body}");
        break;
      case 403:
        showLoginErrorBottomSheet(403, "Forbidden: ${response.body}");
        break;
      case 500:
        showLoginErrorBottomSheet(500, "Server Error:: ${response.body}");
        break;
      default:
        showLoginErrorBottomSheet(response.statusCode, "Unhandled Error: ${response.body}");
        break;
    }
  }

  // Retry request after refreshing the token
  static Future<http.Response?> _retryRequestAfterRefresh(
      Future<http.Response?> Function() originalRequest) async {
    final refreshed = await refreshAccessToken();
    if (refreshed) {
      return await originalRequest();
    } else {
      return null;
    }
  }

  // Refresh access token
  static Future<bool> refreshAccessToken() async {
    final refreshToken = await TokenManager.getRefreshToken();
    final uri = Uri.parse('${UrlManager.base_url}${UrlManager.api_version}token/refresh');
    var body = json.encode({
      "AuthParameters": {"REFRESH_TOKEN":'$refreshToken'},
      "ClientId": UrlManager.client_id,
    });

    debugPrint('Calling URL: $uri');
    debugPrint('Calling Body: $body');

    try {
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: body,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        debugPrint('RefreshTokenValue: $data');
        final newAccessToken = data['AuthenticationResult']['AccessToken'];
        await TokenManager.setToken(newAccessToken);
        return true;
      } else {
        TokenManager.clearToken();
        Get.offAllNamed('/login');
        return false;
      }
    } catch (e) {
      print("Token refresh error: $e");
      return false;
    }
  }

}
