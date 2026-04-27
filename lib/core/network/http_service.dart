import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter_boilerplate/core/di/injector.dart';
import 'package:flutter_boilerplate/core/utils/preferences/app_preferences.dart';
import 'package:flutter_boilerplate/core/utils/app_helper.dart';
import 'package:injectable/injectable.dart' hide Environment;

import 'package:flutter_boilerplate/core/utils/environment/environment.dart';
import 'package:flutter_boilerplate/core/network/token_interceptor.dart';

@Injectable()
class HttpService {
  Dio client({bool requireAuth = false, bool isFormDataRequest = false}) {
    final config = Environment().config;
    final accessToken = getIt<AppPreferences>().accessToken;
    final authHeader = (accessToken != null && accessToken.isNotEmpty)
        ? 'Bearer $accessToken'
        : ((config.proxyBearerToken ?? '').isNotEmpty
            ? 'Bearer ${config.proxyBearerToken}'
            : null);
    final dio = Dio(
      BaseOptions(
        baseUrl: config.apiHost,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        sendTimeout: const Duration(seconds: 60),
        validateStatus: (status) => status != null && status >= 200 && status < 300,
        headers: {
          'Accept':
              'application/json, application/geo+json, application/gpx+xml, img/png; charset=utf-8',
          if (!isFormDataRequest) 'Content-type': 'application/json',
          if (authHeader != null) 'Authorization': authHeader,
        },
      ),
    );

    if (config.useCookieSession) {
      dio.interceptors.add(CookieManager(getIt<CookieJar>()));
    }

    dio.interceptors.add(
      TokenExpiredInterceptor(onJwtExpired: AppHelper.onJwtExpiredCallback),
    );
    dio.interceptors.add(
      LogInterceptor(
        responseBody: true,
        requestBody: true,
      ),
    );
    return dio;
  }
}
