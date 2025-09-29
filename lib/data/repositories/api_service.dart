import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  /// GET request
  Future<dynamic> getRequest(
    String fullUrl, {
    Map<String, String>? headers,
  }) async {
    try {
      final uri = Uri.parse(fullUrl);
      final response = await http.get(uri, headers: headers);
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('GET request failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('GET request error: $e');
    }
  }

  /// POST request
  Future<dynamic> postRequest(
    String fullUrl, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
  }) async {
    try {
      final uri = Uri.parse(fullUrl);
      final response = await http.post(
        uri,
        headers: headers ?? {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception('POST request failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('POST request error: $e');
    }
  }
}
