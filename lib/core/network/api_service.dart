import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';
import '../errors/exceptions.dart';

class ApiService {
  final http.Client client;

  ApiService({required this.client});

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.tokenKey);
  }

  Future<dynamic> get(String endpoint, {Map<String, String>? headers}) async {
    try {
      final token = await getToken();
      final Map<String, String> requestHeaders = {
        'Content-Type': 'application/json',
        ...?headers,
      };

      if (token != null && token.isNotEmpty) {
        requestHeaders['Authorization'] = token;
      }

      final response = await client.get(
        Uri.parse('${AppConstants.baseUrl}$endpoint'),
        headers: requestHeaders,
      );

      return _handleResponse(response);
    } catch (e) {
      throw ServerException(e.toString().replaceFirst('Exception: ', ''));
    }
  }

  dynamic _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        if (response.body.isEmpty) return {};
        try {
          final responseJson = json.decode(response.body);
          return responseJson;
        } catch (e) {
          throw ServerException('Invalid JSON response');
        }
      case 400:
        throw ServerException('Bad Request');
      case 401:
        throw ServerException('Unauthorized');
      case 403:
        throw ServerException('Forbidden');
      case 404:
        throw ServerException('Not Found');
      case 500:
        throw ServerException('Internal Server Error');
      default:
        throw ServerException('Server error: ${response.statusCode}');
    }
  }
}