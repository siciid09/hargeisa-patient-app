/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// API RESPONSE
/// ============================================================

class ApiResponse<T> {
  final bool success;
  final T? data;

  /// Backend error message.
  final String? message;

  /// Backend error code.
  final String? code;

  /// Optional backend details.
  final dynamic details;

  /// HTTP status code, when available.
  final int? statusCode;

  /// Optional metadata such as pagination.
  final Map<String, dynamic>? meta;

  const ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.code,
    this.details,
    this.statusCode,
    this.meta,
  });

  // ==========================================================
  // SUCCESS
  // ==========================================================

  factory ApiResponse.success({
    required T data,
    int? statusCode,
    Map<String, dynamic>? meta,
  }) {
    return ApiResponse<T>(
      success: true,
      data: data,
      statusCode: statusCode,
      meta: meta,
    );
  }

  // ==========================================================
  // FAILURE
  // ==========================================================

  factory ApiResponse.failure({
    required String message,
    String? code,
    dynamic details,
    int? statusCode,
  }) {
    return ApiResponse<T>(
      success: false,
      message: message,
      code: code,
      details: details,
      statusCode: statusCode,
    );
  }

  // ==========================================================
  // JSON
  // ==========================================================

  /// Creates an ApiResponse from the backend's JSON envelope.
  ///
  /// The caller supplies `dataParser` to convert `data`
  /// into the desired model.
  factory ApiResponse.fromJson(
    Map<String, dynamic> json, {
    T Function(dynamic json)? dataParser,
    int? statusCode,
  }) {
    final rawSuccess = json['success'];

    final success =
        rawSuccess is bool
            ? rawSuccess
            : false;

    T? parsedData;

    if (success &&
        dataParser != null &&
        json.containsKey('data')) {
      parsedData =
          dataParser(json['data']);
    }

    final rawError = json['error'];

    String? message;
    String? code;
    dynamic details;

    if (rawError is Map) {
      message =
          rawError['message']?.toString();

      code =
          rawError['code']?.toString();

      details =
          rawError['details'];
    }

    final rawMeta = json['meta'];

    Map<String, dynamic>? meta;

    if (rawMeta is Map) {
      meta = Map<String, dynamic>.from(
        rawMeta,
      );
    }

    return ApiResponse<T>(
      success: success,
      data: parsedData,
      message: message,
      code: code,
      details: details,
      statusCode: statusCode,
      meta: meta,
    );
  }

  // ==========================================================
  // CONVENIENCE
  // ==========================================================

  bool get hasData =>
      data != null;

  bool get hasError =>
      !success;

  /// Returns data or throws if response is unsuccessful.
  T requireData() {
    if (!success) {
      throw StateError(
        message ??
            'API request failed.',
      );
    }

    if (data == null) {
      throw StateError(
        'API response contains no data.',
      );
    }

    return data as T;
  }

  @override
  String toString() {
    return 'ApiResponse<$T>('
        'success: $success, '
        'statusCode: $statusCode, '
        'message: $message, '
        'code: $code, '
        'data: $data'
        ')';
  }
}