import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_exception.dart';
import 'api_response.dart';

/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// API CLIENT
/// ============================================================
///
/// Central HTTP client for the Flutter application.
///
/// Responsibilities:
///   - Base URL
///   - Authorization
///   - JSON encoding / decoding
///   - GET / POST / PUT / PATCH / DELETE
///   - Timeout handling
///   - Error normalization
///   - Consistent API response parsing
///
/// Feature modules should NOT create their own http.Client
/// instances unless there is a specific reason.
///

class ApiClient {
  final String baseUrl;

  /// HTTP client can be injected for testing.
  final http.Client httpClient;

  /// Default request timeout.
  final Duration timeout;

  /// Optional callback to retrieve the current token.
  ///
  /// This makes authentication independent from networking.
  final Future<String?> Function()? tokenProvider;

  /// Optional callback when backend returns 401.
  ///
  /// The auth layer can use this to clear the local session.
  final Future<void> Function()? onUnauthorized;

  /// Optional static organization ID.
  ///
  /// Useful later for tenant-aware deployments.
  final String? organizationId;

  /// Optional facility ID.
  final String? facilityId;

  ApiClient({
    required this.baseUrl,
    http.Client? httpClient,
    this.timeout =
        const Duration(seconds: 30),
    this.tokenProvider,
    this.onUnauthorized,
    this.organizationId,
    this.facilityId,
  }) : httpClient =
            httpClient ?? http.Client();

  // ==========================================================
  // GET
  // ==========================================================

  Future<ApiResponse<T>> get<T>(
    String path, {
    Map<String, String>? queryParameters,
    Map<String, String>? headers,
    T Function(dynamic json)? dataParser,
  }) async {
    return _request<T>(
      method: 'GET',
      path: path,
      queryParameters: queryParameters,
      headers: headers,
      dataParser: dataParser,
    );
  }

  // ==========================================================
  // POST
  // ==========================================================

  Future<ApiResponse<T>> post<T>(
    String path, {
    dynamic body,
    Map<String, String>? queryParameters,
    Map<String, String>? headers,
    T Function(dynamic json)? dataParser,
  }) async {
    return _request<T>(
      method: 'POST',
      path: path,
      body: body,
      queryParameters: queryParameters,
      headers: headers,
      dataParser: dataParser,
    );
  }

  // ==========================================================
  // PUT
  // ==========================================================

  Future<ApiResponse<T>> put<T>(
    String path, {
    dynamic body,
    Map<String, String>? queryParameters,
    Map<String, String>? headers,
    T Function(dynamic json)? dataParser,
  }) async {
    return _request<T>(
      method: 'PUT',
      path: path,
      body: body,
      queryParameters: queryParameters,
      headers: headers,
      dataParser: dataParser,
    );
  }

  // ==========================================================
  // PATCH
  // ==========================================================

  Future<ApiResponse<T>> patch<T>(
    String path, {
    dynamic body,
    Map<String, String>? queryParameters,
    Map<String, String>? headers,
    T Function(dynamic json)? dataParser,
  }) async {
    return _request<T>(
      method: 'PATCH',
      path: path,
      body: body,
      queryParameters: queryParameters,
      headers: headers,
      dataParser: dataParser,
    );
  }

  // ==========================================================
  // DELETE
  // ==========================================================

  Future<ApiResponse<T>> delete<T>(
    String path, {
    dynamic body,
    Map<String, String>? queryParameters,
    Map<String, String>? headers,
    T Function(dynamic json)? dataParser,
  }) async {
    return _request<T>(
      method: 'DELETE',
      path: path,
      body: body,
      queryParameters: queryParameters,
      headers: headers,
      dataParser: dataParser,
    );
  }

  // ==========================================================
  // CORE REQUEST
  // ==========================================================

  Future<ApiResponse<T>> _request<T>({
    required String method,
    required String path,
    dynamic body,
    Map<String, String>? queryParameters,
    Map<String, String>? headers,
    T Function(dynamic json)? dataParser,
  }) async {
    final uri =
        _buildUri(
      path,
      queryParameters,
    );

    final requestHeaders =
        await _buildHeaders(
      headers,
    );

    final encodedBody =
        _encodeBody(body);

    http.Response response;

    try {
      response =
          await _send(
        method: method,
        uri: uri,
        headers: requestHeaders,
        body: encodedBody,
      ).timeout(timeout);
    } on TimeoutException catch (e) {
      throw ApiException.timeout(
        cause: e,
      );
    } on http.ClientException catch (e) {
      throw ApiException.network(
        cause: e,
      );
    } catch (e) {
      if (e is ApiException) {
        rethrow;
      }

      throw ApiException.network(
        cause: e,
      );
    }

    return _processResponse<T>(
      response,
      dataParser: dataParser,
    );
  }

  // ==========================================================
  // HTTP SEND
  // ==========================================================

  Future<http.Response> _send({
    required String method,
    required Uri uri,
    required Map<String, String> headers,
    String? body,
  }) {
    switch (method.toUpperCase()) {
      case 'GET':
        return httpClient.get(
          uri,
          headers: headers,
        );

      case 'POST':
        return httpClient.post(
          uri,
          headers: headers,
          body: body,
        );

      case 'PUT':
        return httpClient.put(
          uri,
          headers: headers,
          body: body,
        );

      case 'PATCH':
        return httpClient.patch(
          uri,
          headers: headers,
          body: body,
        );

      case 'DELETE':
        return httpClient.delete(
          uri,
          headers: headers,
          body: body,
        );

      default:
        throw ApiException.unknown(
          message:
              'Unsupported HTTP method: $method',
        );
    }
  }

  // ==========================================================
  // URI
  // ==========================================================

  Uri _buildUri(
    String path,
    Map<String, String>? queryParameters,
  ) {
    final normalizedBase =
        baseUrl.endsWith('/')
            ? baseUrl.substring(
                0,
                baseUrl.length - 1,
              )
            : baseUrl;

    final normalizedPath =
        path.startsWith('/')
            ? path
            : '/$path';

    final uri = Uri.parse(
      '$normalizedBase$normalizedPath',
    );

    if (queryParameters == null ||
        queryParameters.isEmpty) {
      return uri;
    }

    final existingQuery =
        Map<String, String>.from(
      uri.queryParameters,
    );

    existingQuery.addAll(
      queryParameters,
    );

    return uri.replace(
      queryParameters:
          existingQuery,
    );
  }

  // ==========================================================
  // HEADERS
  // ==========================================================

  Future<Map<String, String>>
      _buildHeaders(
    Map<String, String>? customHeaders,
  ) async {
    final headers =
        <String, String>{
      'Accept':
          'application/json',

      'Content-Type':
          'application/json',

      'X-Client':
          'hargeisa-public-app',

      'X-Client-Version':
          '1.0.0',
    };

    // --------------------------------------------------------
    // AUTHORIZATION
    // --------------------------------------------------------

    if (tokenProvider != null) {
      final token =
          await tokenProvider!();

      if (token != null &&
          token.trim().isNotEmpty) {
        headers['Authorization'] =
            'Bearer ${token.trim()}';
      }
    }

    // --------------------------------------------------------
    // TENANT CONTEXT
    // --------------------------------------------------------

    if (organizationId != null &&
        organizationId!
            .trim()
            .isNotEmpty) {
      headers['X-Organization-Id'] =
          organizationId!;
    }

    if (facilityId != null &&
        facilityId!
            .trim()
            .isNotEmpty) {
      headers['X-Facility-Id'] =
          facilityId!;
    }

    // --------------------------------------------------------
    // CUSTOM HEADERS OVERRIDE DEFAULTS
    // --------------------------------------------------------

    if (customHeaders != null) {
      headers.addAll(
        customHeaders,
      );
    }

    return headers;
  }

  // ==========================================================
  // BODY
  // ==========================================================

  String? _encodeBody(
    dynamic body,
  ) {
    if (body == null) {
      return null;
    }

    if (body is String) {
      return body;
    }

    try {
      return jsonEncode(body);
    } catch (e) {
      throw ApiException.parsing(
        message:
            'Unable to encode request data.',
        cause: e,
      );
    }
  }

  // ==========================================================
  // RESPONSE
  // ==========================================================

  ApiResponse<T> _processResponse<T>(
    http.Response response, {
    T Function(dynamic json)? dataParser,
  }) {
    final statusCode =
        response.statusCode;

    final body =
        response.body.trim();

    dynamic jsonBody;

    if (body.isNotEmpty) {
      try {
        jsonBody =
            jsonDecode(body);
      } catch (e) {
        throw ApiException.parsing(
          cause: e,
        );
      }
    }

    // --------------------------------------------------------
    // HTTP STATUS
    // --------------------------------------------------------

    if (statusCode == 401) {
      _handleUnauthorized();

      throw ApiException.unauthorized(
        code: _extractErrorCode(
          jsonBody,
        ),
        details:
            _extractErrorDetails(
          jsonBody,
        ),
        message:
            _extractErrorMessage(
              jsonBody,
            ) ??
            'Your session has expired. Please sign in again.',
      );
    }

    if (statusCode == 403) {
      throw ApiException.forbidden(
        code: _extractErrorCode(
          jsonBody,
        ),
        details:
            _extractErrorDetails(
          jsonBody,
        ),
        message:
            _extractErrorMessage(
              jsonBody,
            ) ??
            'You do not have permission to perform this action.',
      );
    }

    if (statusCode == 404) {
      throw ApiException.notFound(
        code: _extractErrorCode(
          jsonBody,
        ),
        details:
            _extractErrorDetails(
          jsonBody,
        ),
        message:
            _extractErrorMessage(
              jsonBody,
            ) ??
            'The requested resource was not found.',
      );
    }

    if (statusCode == 400 ||
        statusCode == 422) {
      throw ApiException.validation(
        code: _extractErrorCode(
          jsonBody,
        ),
        details:
            _extractErrorDetails(
          jsonBody,
        ),
        message:
            _extractErrorMessage(
              jsonBody,
            ) ??
            'The submitted data is invalid.',
      );
    }

    if (statusCode >= 500) {
      throw ApiException.server(
        statusCode: statusCode,
        code: _extractErrorCode(
          jsonBody,
        ),
        details:
            _extractErrorDetails(
          jsonBody,
        ),
        message:
            _extractErrorMessage(
              jsonBody,
            ) ??
            'The server encountered an error. Please try again.',
      );
    }

    if (statusCode < 200 ||
        statusCode >= 300) {
      throw ApiException.http(
        statusCode: statusCode,
        code: _extractErrorCode(
          jsonBody,
        ),
        details:
            _extractErrorDetails(
          jsonBody,
        ),
        message:
            _extractErrorMessage(
              jsonBody,
            ) ??
            'The request failed.',
      );
    }

    // --------------------------------------------------------
    // EMPTY RESPONSE
    // --------------------------------------------------------

    if (body.isEmpty) {
      return ApiResponse<T>.success(
        data: null as T,
        statusCode: statusCode,
      );
    }

    // --------------------------------------------------------
    // EXPECTED ENVELOPE
    // --------------------------------------------------------

    if (jsonBody is Map<String, dynamic>) {
      final responseData =
          ApiResponse<T>.fromJson(
        jsonBody,
        dataParser: dataParser,
        statusCode: statusCode,
      );

      if (!responseData.success) {
        throw ApiException.http(
          statusCode: statusCode,
          message:
              responseData.message ??
              'The API request failed.',
          code: responseData.code,
          details:
              responseData.details,
        );
      }

      return responseData;
    }

    // --------------------------------------------------------
    // RAW SUCCESS PAYLOAD
    // --------------------------------------------------------
    //
    // Useful for endpoints that may eventually return:
    //
    // [
    //   {...},
    //   {...}
    // ]
    //
    // or another direct JSON value.
    //

    T? parsed;

    if (dataParser != null) {
      parsed =
          dataParser(jsonBody);
    } else {
      parsed =
          jsonBody as T?;
    }

    return ApiResponse<T>.success(
      data: parsed as T,
      statusCode: statusCode,
    );
  }

  // ==========================================================
  // ERROR EXTRACTION
  // ==========================================================

  String? _extractErrorMessage(
    dynamic json,
  ) {
    if (json is! Map) {
      return null;
    }

    final error =
        json['error'];

    if (error is Map) {
      final message =
          error['message'];

      if (message != null) {
        return message.toString();
      }
    }

    final message =
        json['message'];

    if (message != null) {
      return message.toString();
    }

    return null;
  }

  String? _extractErrorCode(
    dynamic json,
  ) {
    if (json is! Map) {
      return null;
    }

    final error =
        json['error'];

    if (error is Map) {
      final code =
          error['code'];

      if (code != null) {
        return code.toString();
      }
    }

    final code =
        json['code'];

    if (code != null) {
      return code.toString();
    }

    return null;
  }

  dynamic _extractErrorDetails(
    dynamic json,
  ) {
    if (json is! Map) {
      return null;
    }

    final error =
        json['error'];

    if (error is Map) {
      return error['details'];
    }

    return json['details'];
  }

  // ==========================================================
  // UNAUTHORIZED
  // ==========================================================

  void _handleUnauthorized() {
    if (onUnauthorized == null) {
      return;
    }

    // Do not await here because this method is called while
    // processing a response. Auth state can clear itself
    // asynchronously.
    onUnauthorized!();
  }

  // ==========================================================
  // CLOSE
  // ==========================================================

  void close() {
    httpClient.close();
  }
}