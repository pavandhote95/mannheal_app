import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import 'package:http/retry.dart';

class ApiService {
  static final box = GetStorage();
  static const String baseUrl = "https://mannheal.citycross.in/api/";
  static const Duration timeoutDuration = Duration(seconds: 10);
  static const Duration cacheDuration = Duration(minutes: 30);

  // Persistent HTTP client for connection pooling
  static final http.Client _client = RetryClient(
    http.Client(),
    retries: 3,
    when: (response) =>
    response.statusCode == 503 || response.statusCode == 504,
    whenError: (exception, stackTrace) =>
    exception is SocketException || exception is TimeoutException,
    delay: (retryCount) => Duration(milliseconds: 500 * retryCount),
  );

  // Unified headers for all requests
  static Map<String, String> _getHeaders({bool isJson = false}) {
    String? authToken = box.read('token');
    print('Token: $authToken');

    return {
      if (isJson) "Content-Type": "application/json",
      if (!isJson) "Content-Type": "application/x-www-form-urlencoded",
      "Connection": "keep-alive",
      if (authToken != null) "Authorization": "Bearer $authToken",
    };
  }

  // Validate HTTPS
  static void _validateHttps(String url) {
    if (!url.startsWith('https://')) {
      throw Exception('Non-HTTPS URL detected. Only HTTPS is allowed: $url');
    }
  }

  // Cache handling
  static Future<Map<String, dynamic>?> _getCachedResponse(String endpoint) async {
    final cachedData = box.read(endpoint);
    if (cachedData != null) {
      final cachedTimestamp = box.read('${endpoint}_timestamp') as int?;
      if (cachedTimestamp != null &&
          DateTime.now().millisecondsSinceEpoch - cachedTimestamp <
              cacheDuration.inMilliseconds) {
        return cachedData as Map<String, dynamic>;
      } else {
        // Cache expired or invalid
        box.remove(endpoint);
        box.remove('${endpoint}_timestamp');
      }
    }
    return null;
  }

  static Future<void> _cacheResponse(
      String endpoint, Map<String, dynamic> response) async {
    await box.write(endpoint, response);
    await box.write(
        '${endpoint}_timestamp', DateTime.now().millisecondsSinceEpoch);
  }

  // Handle HTTP response consistently
  static Future<Map<String, dynamic>> _handleRequest(
      Future<http.Response> request,
      String endpoint, {
        required String method, // Add method parameter to identify request type
      }) async {
    try {
      final response = await request.timeout(timeoutDuration);
      final data = json.decode(response.body);

      switch (response.statusCode) {
        case 200:
        // Cache successful GET responses
          if (method == 'GET') {
            await _cacheResponse(endpoint, {"status": true, "data": data});
          }
          return {"status": true, "data": data};

        case 401:
          return {
            "status": false,
            "message": "Unauthorized: Please log in again."
          };
        case 403:
          return {
            "status": false,
            "message": "Forbidden: You don't have permission to access this."
          };
        case 429:
          return {
            "status": false,
            "message": "Too many requests: Please try again later."
          };
        case 500:
          return {
            "status": false,
            "message": "Server error: Please try again later."
          };
        default:
          String errorMessage = data["message"] ?? "Something went wrong";
          if (data["errors"] != null) {
            errorMessage = (data["errors"] as Map<String, dynamic>)
                .values
                .map((e) => e is List ? e.join("\n") : e.toString())
                .join("\n");
          }
          return {"status": false, "message": errorMessage};
      }
    } on SocketException {
      return {
        "status": false,
        "message": "No internet connection. Please check your network."
      };
    } on TimeoutException {
      return {
        "status": false,
        "message": "Request timed out. Please try again."
      };
    } on FormatException {
      return {
        "status": false,
        "message": "Invalid response format from server."
      };
    } catch (e) {
      return {
        "status": false,
        "message": "An unexpected error occurred: ${e.toString()}"
      };
    }
  }

  // POST method (supports both JSON and form data)
  static Future<Map<String, dynamic>> post(
      String endpoint,
      Map<String, dynamic> body, {
        bool isJson = true,
      }) async {
    _validateHttps('$baseUrl$endpoint');
    final url = Uri.parse('$baseUrl$endpoint');
    final headers = _getHeaders(isJson: isJson);

    return await _handleRequest(
      _client.post(url, headers: headers, body: isJson ? json.encode(body) : body),
      endpoint,
      method: 'POST',
    );
  }

  // GET method
  static Future<Map<String, dynamic>> get(
      String endpoint, {
        Map<String, String>? additionalHeaders,
      }) async {
    _validateHttps('$baseUrl$endpoint');
    final url = Uri.parse('$baseUrl$endpoint');

    // Check cache first
    final cachedResponse = await _getCachedResponse(endpoint);
    if (cachedResponse != null) {
      return cachedResponse;
    }

    final headers = {
      ..._getHeaders(isJson: false),
      if (additionalHeaders != null) ...additionalHeaders,
    };

    return await _handleRequest(
      _client.get(url, headers: headers),
      endpoint,
      method: 'GET',
    );
  }

  // DELETE method
  static Future<Map<String, dynamic>> delete(
      String endpoint, {
        Map<String, String>? additionalHeaders,
      }) async {
    _validateHttps('$baseUrl$endpoint');
    final url = Uri.parse('$baseUrl$endpoint');
    final headers = {
      ..._getHeaders(isJson: false),
      if (additionalHeaders != null) ...additionalHeaders,
    };

    return await _handleRequest(
      _client.delete(url, headers: headers),
      endpoint,
      method: 'DELETE',
    );
  }

  // MULTIPART POST method for file uploads
  static Future<Map<String, dynamic>> multipartPost({
    required String endpoint,
    required Map<String, String> fields,
    File? imageFile,
    String fileFieldName = 'image',
  }) async {
    _validateHttps('$baseUrl$endpoint');
    try {
      final url = Uri.parse('$baseUrl$endpoint');
      final request = http.MultipartRequest('POST', url);

      // Add headers
      final token = box.read('token');
      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }

      // Add form fields
      request.fields.addAll(fields);

      // Add image file if provided
      if (imageFile != null) {
        request.files.add(await http.MultipartFile.fromPath(
          fileFieldName,
          imageFile.path,
        ));
      }

      final streamedResponse = await request.send().timeout(timeoutDuration);
      final responseString = await streamedResponse.stream.bytesToString();
      final responseData = json.decode(responseString);

      switch (streamedResponse.statusCode) {
        case 200:
          return {"status": true, "data": responseData};
        case 401:
          return {
            "status": false,
            "message": "Unauthorized: Please log in again."
          };
        case 403:
          return {
            "status": false,
            "message": "Forbidden: You don't have permission to access this."
          };
        case 429:
          return {
            "status": false,
            "message": "Too many requests: Please try again later."
          };
        case 500:
          return {
            "status": false,
            "message": "Server error: Please try again later."
          };
        default:
          String errorMessage = responseData["message"] ?? "Something went wrong";
          if (responseData["errors"] != null) {
            errorMessage = (responseData["errors"] as Map<String, dynamic>)
                .values
                .map((e) => e is List ? e.join("\n") : e.toString())
                .join("\n");
          }
          return {"status": false, "message": errorMessage};
      }
    } on SocketException {
      return {
        "status": false,
        "message": "No internet connection. Please check your network."
      };
    } on TimeoutException {
      return {
        "status": false,
        "message": "Request timed out. Please try again."
      };
    } on FormatException {
      return {
        "status": false,
        "message": "Invalid response format from server."
      };
    } catch (e) {
      return {
        "status": false,
        "message": "An error occurred: ${e.toString()}"
      };
    }
  }

  // Close the HTTP client when no longer needed
  static void dispose() {
    _client.close();
  }
}