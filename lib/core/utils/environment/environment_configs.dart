import 'package:flutter_boilerplate/core/utils/environment/base_config.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class DevConfig implements BaseConfig {
  bool _asBool(String key, {required bool fallback}) {
    final value = dotenv.maybeGet(key);
    if (value == null) return fallback;
    return value.toLowerCase().trim() == 'true';
  }

  @override
  String get apiHost => dotenv.get('DEV_API_BASE_URL');
  @override
  String get apiPathPrefix =>
      dotenv.maybeGet('DEV_API_PATH_PREFIX') ??
      dotenv.maybeGet('API_PATH_PREFIX') ??
      '/api/v1';
  @override
  String get apiAuthMode =>
      dotenv.maybeGet('DEV_API_AUTH_MODE') ??
      dotenv.maybeGet('API_AUTH_MODE') ??
      'proxy';
  @override
  bool get useCookieSession => _asBool(
        'DEV_USE_COOKIE_SESSION',
        fallback: _asBool('USE_COOKIE_SESSION', fallback: false),
      );
  @override
  String? get proxyBearerToken =>
      dotenv.maybeGet('DEV_PROXY_BEARER_TOKEN') ??
      dotenv.maybeGet('PROXY_BEARER_TOKEN');
  @override
  bool get reportErrors => false;
  @override
  bool get trackEvents => false;
  @override
  bool get useHttpsScheme => false;
}

class StagingConfig implements BaseConfig {
  bool _asBool(String key, {required bool fallback}) {
    final value = dotenv.maybeGet(key);
    if (value == null) return fallback;
    return value.toLowerCase().trim() == 'true';
  }

  @override
  String get apiHost => dotenv.get('STAGING_API_BASE_URL');
  @override
  String get apiPathPrefix =>
      dotenv.maybeGet('STAGING_API_PATH_PREFIX') ??
      dotenv.maybeGet('API_PATH_PREFIX') ??
      '/api/v1';
  @override
  String get apiAuthMode =>
      dotenv.maybeGet('STAGING_API_AUTH_MODE') ??
      dotenv.maybeGet('API_AUTH_MODE') ??
      'proxy';
  @override
  bool get useCookieSession => _asBool(
        'STAGING_USE_COOKIE_SESSION',
        fallback: _asBool('USE_COOKIE_SESSION', fallback: false),
      );
  @override
  String? get proxyBearerToken =>
      dotenv.maybeGet('STAGING_PROXY_BEARER_TOKEN') ??
      dotenv.maybeGet('PROXY_BEARER_TOKEN');

  @override
  bool get reportErrors => true;
  @override
  bool get trackEvents => false;
  @override
  bool get useHttpsScheme => true;
}

class ProdConfig implements BaseConfig {
  bool _asBool(String key, {required bool fallback}) {
    final value = dotenv.maybeGet(key);
    if (value == null) return fallback;
    return value.toLowerCase().trim() == 'true';
  }

  @override
  String get apiHost => dotenv.get('PROD_API_BASE_URL');
  @override
  String get apiPathPrefix =>
      dotenv.maybeGet('PROD_API_PATH_PREFIX') ??
      dotenv.maybeGet('API_PATH_PREFIX') ??
      '/api/v1';
  @override
  String get apiAuthMode =>
      dotenv.maybeGet('PROD_API_AUTH_MODE') ??
      dotenv.maybeGet('API_AUTH_MODE') ??
      'proxy';
  @override
  bool get useCookieSession => _asBool(
        'PROD_USE_COOKIE_SESSION',
        fallback: _asBool('USE_COOKIE_SESSION', fallback: false),
      );
  @override
  String? get proxyBearerToken =>
      dotenv.maybeGet('PROD_PROXY_BEARER_TOKEN') ??
      dotenv.maybeGet('PROXY_BEARER_TOKEN');
  @override
  bool get reportErrors => true;
  @override
  bool get trackEvents => true;
  @override
  bool get useHttpsScheme => true;
}
