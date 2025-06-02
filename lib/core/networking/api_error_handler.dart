import 'package:dio/dio.dart';

import 'api_error_model.dart';

class ApiErrorHandler {
  static ApiErrorModel handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionError:
          return ApiErrorModel(meta: Meta(message: "Connection error with the server"));
        case DioExceptionType.cancel:
          return ApiErrorModel(meta: Meta(message: "Request to server was cancelled"));
        case DioExceptionType.connectionTimeout:
          return ApiErrorModel(meta: Meta(message: "Connection timeout with the server"));
        case DioExceptionType.unknown:
          return ApiErrorModel(
              meta:  Meta(message: "Unknown error occurred while communicating with the server"));
        case DioExceptionType.receiveTimeout:
          return ApiErrorModel(
              meta: Meta(message: "Receive timeout in connection with the server"));
        case DioExceptionType.badResponse:
          return _handleError(error.response?.data);
        case DioExceptionType.sendTimeout:
          return ApiErrorModel(
              meta: Meta(message: "Send timeout in connection with the server"));
        default:
          return ApiErrorModel(meta: Meta(message: "An unexpected error occurred"));
      }
    } else {
      return ApiErrorModel(
        meta: Meta(message: "An unexpected error occurred: ${error.toString()}"),
      );  
    }
  }
}

ApiErrorModel _handleError(dynamic data) {
  return ApiErrorModel(
     meta: Meta( message: data['message'] ?? "Unknown error occurreddddd" , code: data['code'] ?? 500) ,
    
    error: data['error'],
  );
}