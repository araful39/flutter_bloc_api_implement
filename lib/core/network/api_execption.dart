import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException({required this.message, this.statusCode});

  @override
  String toString() => message;

  factory ApiException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiException(message: "Connection timeout with API server");
      case DioExceptionType.sendTimeout:
        return ApiException(message: "Send timeout in connection with API server");
      case DioExceptionType.receiveTimeout:
        return ApiException(message: "Receive timeout in connection with API server");
      case DioExceptionType.badResponse:
        return _handleError(error.response?.statusCode, error.response?.data);
      case DioExceptionType.cancel:
        return ApiException(message: "Request to API server was cancelled");
      case DioExceptionType.connectionError:
        return ApiException(message: "No internet connection");
      default:
        return ApiException(message: "Something went wrong");
    }
  }

  static ApiException _handleError(int? statusCode, dynamic error) {
    String message = "Something went wrong";
    
    if (error != null && error is Map) {
      message = error['message'] ?? error['error'] ?? message;
    }

    switch (statusCode) {
      case 400:
        return ApiException(message: message, statusCode: 400);
      case 401:
        return ApiException(message: "Unauthorized", statusCode: 401);
      case 403:
        return ApiException(message: "Forbidden", statusCode: 403);
      case 404:
        return ApiException(message: message, statusCode: 404);
      case 500:
        return ApiException(message: "Internal server error", statusCode: 500);
      default:
        return ApiException(message: message, statusCode: statusCode);
    }
  }
}
