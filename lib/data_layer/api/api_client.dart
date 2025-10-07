import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../../utils/app_urls.dart';
import '../model/response/error_response.dart';


class ApiClient {
  String appBaseUrl = '';
  String directBaseUrl = '';
  static const String noInternetMessage =
      'Connection to API server failed due to internet connection';
  final int timeoutInSeconds = 60;
  late Map<String, String> _mainHeaders;
  String? token;

  ApiClient() {
    updateHeader();
  }

  void updateHeader() {
    _mainHeaders = {'Content-Type': 'application/json'};
    appBaseUrl = AppUrls.base;
  }

  Future<Response> postData(String uri, dynamic body,
      {Map<String, String>? headers}) async {
    try {
      debugPrint('====> API Call in postData: $uri\nHeader: $_mainHeaders');
      debugPrint('====> url called in postData: ${appBaseUrl + uri}');
      debugPrint('====> API Body in postData: $body');
      final response = await http
          .post(
        Uri.parse(appBaseUrl + uri),
        body: jsonEncode(body),
        headers: headers ?? _mainHeaders,
      )
          .timeout(Duration(seconds: timeoutInSeconds));
      return handleResponse(response, uri);
    } catch (e) {
      debugPrint('Error in postData: ${e.toString()}');
      return Response(
          statusCode: 1,
          statusText: noInternetMessage,
          body: null,
          headers: {});
    }
  }







  Future<Response> getData(String uri,
      {Map<String, dynamic>? query, Map<String, String>? headers}) async {
    try {
      debugPrint('====> API Call in getData: $uri\nHeader: $_mainHeaders');
      debugPrint('====> url called in getData: ${appBaseUrl + uri}');
      final response = await http
          .get(
        Uri.parse(appBaseUrl + uri),
        headers: headers ?? _mainHeaders,
      )
          .timeout(Duration(seconds: timeoutInSeconds));
      return handleResponse(response, uri);
    } catch (e) {
      debugPrint('Error in getData: ${e.toString()}');
      return Response(
          statusCode: 1,
          statusText: noInternetMessage,
          body: null,
          headers: {});
    }
  }









  Response handleResponse(http.Response response, String uri) {
    dynamic body;
    try {
      body = jsonDecode(response.body);
    } catch (e) {
      debugPrint('Error decoding response body: $e');
    }

    final bodyResponse = Response(
      body: body ?? response.body,
      headers: response.headers,
      statusCode: response.statusCode,
      statusText: response.reasonPhrase,
    );

    if (bodyResponse.statusCode != 200 &&
        bodyResponse.body != null &&
        bodyResponse.body is! String) {
      if (bodyResponse.body.toString().contains('errors')) {
        final errorResponse = ErrorResponse.fromJson(bodyResponse.body);
        return Response(
          statusCode: bodyResponse.statusCode,
          body: bodyResponse.body,
          statusText: errorResponse.errors?.first ?? 'Unknown error',
          headers: {},
        );
      } else if (bodyResponse.body.toString().contains('message')) {
        return Response(
          statusCode: bodyResponse.statusCode,
          body: bodyResponse.body,
          statusText: bodyResponse.body['message'],
          headers: {},
        );
      }
    } else if (bodyResponse.statusCode != 200 && bodyResponse.body == null) {
      return Response(
          statusCode: 0,
          statusText: noInternetMessage,
          body: null,
          headers: {});
    }

    debugPrint(
        '====> API Response: [${bodyResponse.statusCode}] $uri\n${bodyResponse.body}');
    return bodyResponse;
  }
}

class Response {
  final dynamic body;
  final String? bodyString;
  final Map<String, String> headers;
  final int statusCode;
  final String? statusText;

  Response({
    required this.body,
    this.bodyString,
    required this.headers,
    required this.statusCode,
    this.statusText,
  });

  get data => null;
}

class Request {
  final Map<String, String> headers;
  final String method;
  final Uri url;

  Request({required this.headers, required this.method, required this.url});
}

class MultipartBody {
  String key;
  File? file;

  MultipartBody(this.key, this.file);
}
