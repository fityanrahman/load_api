import 'package:dio/dio.dart';

class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  factory ApiException.fromDio(DioException error) {
    final data = error.response?.data;
    if (data is Map) {
      final message = data['status_message'];
      if (message is String && message.trim().isNotEmpty) {
        return ApiException(message.trim());
      }
    }

    final message = switch (error.type) {
      DioException.connectionTimeout ||
      DioException.sendTimeout ||
      DioException.receiveTimeout => 'The request timed out. Please try again.',
      DioException.connectionError =>
        'Unable to connect. Please check you internet connection.',
      _ => 'Unable to load movies. Please try again.',
    };
    return ApiException(message);
  }
}
