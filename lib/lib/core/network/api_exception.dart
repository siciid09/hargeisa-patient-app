/// ============================================================
/// HARGEISA GROUP HOSPITAL
/// API EXCEPTION
/// ============================================================
///
/// All API/network failures are normalized into this class.
///
/// Example:
///
/// try {
///   await apiClient.get('/patients');
/// } on ApiException catch (e) {
///   print(e.message);
/// }
///

enum ApiExceptionType {
  /// No internet connection / socket failure.
  network,

  /// Request took too long.
  timeout,

  /// Server returned a non-success HTTP status.
  http,

  /// Server returned invalid JSON.
  parsing,

  /// Authentication is required / expired.
  unauthorized,

  /// User is authenticated but lacks permission.
  forbidden,

  /// Requested resource was not found.
  notFound,

  /// Validation failure from backend.
  validation,

  /// Server-side error.
  server,

  /// Unknown/unclassified failure.
  unknown,
}

class ApiException implements Exception {
  final String message;
  final ApiExceptionType type;

  /// HTTP status code when available.
  final int? statusCode;

  /// Backend error code, for example:
  /// `ValidationError`
  /// `ForbiddenError`
  final String? code;

  /// Optional field/details returned by the backend.
  final dynamic details;

  /// Original exception, when one exists.
  final Object? cause;

  const ApiException({
    required this.message,
    required this.type,
    this.statusCode,
    this.code,
    this.details,
    this.cause,
  });

  // ==========================================================
  // FACTORIES
  // ==========================================================

  factory ApiException.network({
    String message =
        'Unable to connect to the server.',
    Object? cause,
  }) {
    return ApiException(
      message: message,
      type: ApiExceptionType.network,
      cause: cause,
    );
  }

  factory ApiException.timeout({
    String message =
        'The request took too long. Please try again.',
    Object? cause,
  }) {
    return ApiException(
      message: message,
      type: ApiExceptionType.timeout,
      cause: cause,
    );
  }

  factory ApiException.http({
    required int statusCode,
    String message =
        'The server returned an error.',
    String? code,
    dynamic details,
  }) {
    return ApiException(
      message: message,
      type: ApiExceptionType.http,
      statusCode: statusCode,
      code: code,
      details: details,
    );
  }

  factory ApiException.unauthorized({
    String message =
        'Your session has expired. Please sign in again.',
    String? code,
    dynamic details,
  }) {
    return ApiException(
      message: message,
      type: ApiExceptionType.unauthorized,
      statusCode: 401,
      code: code,
      details: details,
    );
  }

  factory ApiException.forbidden({
    String message =
        'You do not have permission to perform this action.',
    String? code,
    dynamic details,
  }) {
    return ApiException(
      message: message,
      type: ApiExceptionType.forbidden,
      statusCode: 403,
      code: code,
      details: details,
    );
  }

  factory ApiException.notFound({
    String message =
        'The requested resource was not found.',
    String? code,
    dynamic details,
  }) {
    return ApiException(
      message: message,
      type: ApiExceptionType.notFound,
      statusCode: 404,
      code: code,
      details: details,
    );
  }

  factory ApiException.validation({
    String message =
        'The submitted data is invalid.',
    String? code,
    dynamic details,
  }) {
    return ApiException(
      message: message,
      type: ApiExceptionType.validation,
      statusCode: 422,
      code: code,
      details: details,
    );
  }

  factory ApiException.parsing({
    String message =
        'The server returned an invalid response.',
    Object? cause,
  }) {
    return ApiException(
      message: message,
      type: ApiExceptionType.parsing,
      cause: cause,
    );
  }

  factory ApiException.server({
    int? statusCode,
    String message =
        'The server encountered an error. Please try again.',
    String? code,
    dynamic details,
  }) {
    return ApiException(
      message: message,
      type: ApiExceptionType.server,
      statusCode: statusCode,
      code: code,
      details: details,
    );
  }

  factory ApiException.unknown({
    String message =
        'An unexpected error occurred.',
    Object? cause,
  }) {
    return ApiException(
      message: message,
      type: ApiExceptionType.unknown,
      cause: cause,
    );
  }

  // ==========================================================
  // HELPERS
  // ==========================================================

  bool get isNetwork =>
      type == ApiExceptionType.network;

  bool get isTimeout =>
      type == ApiExceptionType.timeout;

  bool get isUnauthorized =>
      type == ApiExceptionType.unauthorized ||
      statusCode == 401;

  bool get isForbidden =>
      type == ApiExceptionType.forbidden ||
      statusCode == 403;

  bool get isNotFound =>
      type == ApiExceptionType.notFound ||
      statusCode == 404;

  bool get isValidation =>
      type == ApiExceptionType.validation ||
      statusCode == 400 ||
      statusCode == 422;

  bool get isServerError =>
      type == ApiExceptionType.server ||
      (statusCode != null && statusCode! >= 500);

  @override
  String toString() {
    final buffer = StringBuffer(
      'ApiException(',
    );

    buffer.write(
      'type: ${type.name}',
    );

    if (statusCode != null) {
      buffer.write(
        ', statusCode: $statusCode',
      );
    }

    if (code != null) {
      buffer.write(
        ', code: $code',
      );
    }

    buffer.write(
      ', message: $message',
    );

    buffer.write(')');

    return buffer.toString();
  }
}