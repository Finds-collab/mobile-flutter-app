abstract class BaseConfig {
  String get apiHost;
  String get apiPathPrefix;
  String get apiAuthMode;
  bool get useCookieSession;
  String? get proxyBearerToken;
  bool get useHttpsScheme;
  bool get trackEvents;
  bool get reportErrors;
}
