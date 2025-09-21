class ApiResponse {
  final bool success;
  final dynamic data;
  final String message;
  final int statusCode;

  ApiResponse._({
    required this.success,
    this.data,
    required this.message,
    required this.statusCode,
  });

  /// Success factory
  factory ApiResponse.success({
    dynamic data,
    String? message,
    int statusCode = 200,
  }) {
    return ApiResponse._(
      success: true,
      data: data,
      message: message ?? "Request successful",
      statusCode: statusCode,
    );
  }

  /// Error factory
  factory ApiResponse.error({
    dynamic data,
    String? backendMessage,
    int statusCode = 500,
  }) {
    return ApiResponse._(
      success: false,
      data: data,
      message: _mapErrorMessage(statusCode, backendMessage),
      statusCode: statusCode,
    );
  }

  /// Map backend message or fallback to user-friendly default
  static String _mapErrorMessage(int code, String? backendMessage) {
    if (backendMessage != null && backendMessage.trim().isNotEmpty) {
      return backendMessage;
    }

    switch (code) {
      case 0:
        return "No internet connection. Please check your network.";
      case 400:
        return "Bad request. Please try again.";
      case 401:
        return "Unauthorized. Please login again.";
      case 403:
        return "You don’t have permission to perform this action.";
      case 404:
        return "Requested resource not found.";
      case 408:
        return "Request timed out. Please try again.";
      case 500:
        return "Server error. Please try later.";
      case 503:
        return "Service unavailable. Try again later.";
      default:
        return "Something went wrong. (Error $code)";
    }
  }
}
