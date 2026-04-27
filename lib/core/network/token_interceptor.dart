import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class TokenExpiredInterceptor extends Interceptor {
  TokenExpiredInterceptor({
    required this.onJwtExpired,
  });

  final VoidCallback onJwtExpired;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final statusCode = err.response?.statusCode;
    if (statusCode == 401 || statusCode == 403) {
      onJwtExpired.call();
    }

    super.onError(err, handler);
  }
}
