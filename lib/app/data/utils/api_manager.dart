import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'api_response_wrapper.dart';

class ApiManager {
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
  };

  Future<ApiResponse<dynamic>> post({
    required String url,
    required Map<String, dynamic> body,
    Map<String, String>? headers,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(url),
        body: json.encode(body),
        headers: headers ?? defaultHeaders,
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return ApiResponse.success(json.decode(response.body), code: response.statusCode);
      } else {
        final message = _handleErrorMessage(response);
        return ApiResponse.failure(message, code: response.statusCode);
      }
    } catch (e) {
      return ApiResponse.failure("Network Error: $e");
    }
  }

  String _handleErrorMessage(http.Response response) {
    try {
      final Map<String, dynamic> body = jsonDecode(response.body);

      // Try to extract the actual error message
      final String message = body['message'] ?? 'Something went wrong';

      switch (response.statusCode) {
        case 400:
          return '$message';
        case 401:
          return '$message';
        case 403:
          return '$message';
        case 404:
          return '$message';
        case 500:
          return '$message';
        default:
          return 'Unexpected Error (${response.statusCode}): $message';
      }
    } catch (e) {
      // If decoding fails, show raw response or fallback
      debugPrint("Error parsing response body: $e");
      return 'Unexpected Error (${response.statusCode}): ${response.body}';
    }
  }

}
