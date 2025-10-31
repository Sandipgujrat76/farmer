import 'dart:convert';
import 'package:farmer_app/app/data/utils/url_endpoints.dart';
import 'package:http/http.dart' as http;

import '../../utils/api_manager.dart';
import '../../utils/token_manager.dart';

class ProductService {
  final String _url = '${UrlManager.base_url}${UrlManager.api_version}${UrlManager.amtplProducts}';

  Future<List<dynamic>> fetchProducts({int page = 0, int limit = 50}) async {
    var token= await TokenManager.getToken();
    var headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };

    var request = http.Request('GET', Uri.parse(_url))
      ..body = json.encode({"page": page, "limit": limit})
      ..headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      final responseBody = await response.stream.bytesToString();
      final jsonResponse = json.decode(responseBody);
      return jsonResponse['items'] ?? [];
    } else {
      throw Exception('Failed to load products: ${response.reasonPhrase}');
    }
  }
}
