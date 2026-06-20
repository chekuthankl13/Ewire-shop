import 'dart:convert';
import 'package:http/http.dart' as http;
import '../errors/failure.dart';

class ApiRepository {
  final http.Client client;

  ApiRepository({required this.client});

  Future<dynamic> get(String url) async {
    try {
      final response = await client.get(Uri.parse(url));
      return _handleResponse(response);
    } catch (e) {
      throw ServerException(error: e.toString());
    }
  }

  Future<dynamic> post(String url, {Map<String, dynamic>? body}) async {
    try {
      final response = await client.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: body != null ? jsonEncode(body) : null,
      );
      return _handleResponse(response);
    } catch (e) {
      throw ServerException(error: e.toString());
    }
  }

  Future<dynamic> put(String url, {Map<String, dynamic>? body}) async {
    try {
      final response = await client.put(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: body != null ? jsonEncode(body) : null,
      );
      return _handleResponse(response);
    } catch (e) {
      throw ServerException(error: e.toString());
    }
  }

  Future<dynamic> delete(String url) async {
    try {
      final response = await client.delete(Uri.parse(url));
      return _handleResponse(response);
    } catch (e) {
      throw ServerException(error: e.toString());
    }
  }

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw ServerException(
        error: 'Server error: ${response.statusCode}',
      );
    }
  }
}
