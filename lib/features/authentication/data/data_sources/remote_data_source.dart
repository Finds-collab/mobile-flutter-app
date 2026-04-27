// Remote data operations for authentication
import 'package:flutter_boilerplate/core/data/datasources/base_remote_source.dart';
import 'package:flutter_boilerplate/core/data/models/remote/simple_response.dart';
import 'package:flutter_boilerplate/core/di/injector.dart';
import 'package:flutter_boilerplate/core/network/handlers.dart';
import 'package:flutter_boilerplate/core/network/http_service.dart';
import 'package:flutter_boilerplate/core/utils/environment/environment.dart';
import 'package:flutter_boilerplate/core/utils/preferences/app_preferences.dart';
import 'package:flutter_boilerplate/features/authentication/data/models/auth_response.dart';
import 'package:injectable/injectable.dart' hide Environment;

abstract class AuthenticationRemoteDataSource {
  Future<ApiResult<SimpleResponse>> signUp({
    required String email,
    required String fullname,
    required String password,
  });

  Future<ApiResult<AuthResponse>> login({
    required String email,
    required String password,
  });

  Future<ApiResult<AuthResponse>> verifySignup({
    required String email,
    required String code,
  });

  Future<ApiResult<SimpleResponse>> resendSignupVerifyCode({
    required String email,
  });

  Future<ApiResult<SimpleResponse>> requestPasswordReset({
    required String email,
  });

  Future<ApiResult<SimpleResponse>> verifyPasswordReset({
    required String email,
    required String code,
  });

  Future<ApiResult<SimpleResponse>> resetPassword({
    required String email,
    required String password,
    required String confirmPassword,
  });
}

class AuthEndpoints {
  static String get _prefix => Environment().config.apiPathPrefix;
  static String get signup => '$_prefix/user/sign-up';
  static String get login => '$_prefix/user/login';
  static String get signupVerify => '$_prefix/user/verify-sign-up';
  static String get signupVerifyResend => '$_prefix/user/resend-four-digit-code';
  static String get resetPasswordRequest => '$_prefix/user/reset-password-p1';
  static String get verifyResetPasswordCode =>
      '$_prefix/user/verify-code-reset-password';
  static String get resetPasswordComplete => '$_prefix/user/reset-password-p2';
}

@Injectable(as: AuthenticationRemoteDataSource)
class AuthenticationRemoteDataSourceImpl extends BaseRemoteSource
    implements AuthenticationRemoteDataSource {
  @override
  Future<ApiResult<AuthResponse>> login({
    required String email,
    required String password,
  }) {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.post<Map<String, dynamic>>(
        AuthEndpoints.login,
        data: {
          'email': email,
          'password': password,
        },
      );
      final token = response.data?['accessToken'] as String?;
      if (token != null && token.isNotEmpty) {
        await getIt<AppPreferences>().saveAccessToken(token);
      }

      return ApiResult.success(
        data: AuthResponse.fromJson(response.data!),
      );
    });
  }

  @override
  Future<ApiResult<SimpleResponse>> requestPasswordReset({
    required String email,
  }) {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.post<Map<String, dynamic>>(
        AuthEndpoints.resetPasswordRequest,
        data: {
          'email': email,
        },
      );
      return ApiResult.success(
        data: SimpleResponse.fromJson(response.data!),
      );
    });
  }

  @override
  Future<ApiResult<SimpleResponse>> resendSignupVerifyCode({
    required String email,
  }) {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.post<Map<String, dynamic>>(
        AuthEndpoints.signupVerifyResend,
        data: {
          'email': email,
        },
      );
      return ApiResult.success(
        data: SimpleResponse.fromJson(response.data!),
      );
    });
  }

  @override
  Future<ApiResult<SimpleResponse>> resetPassword({
    required String email,
    required String password,
    required String confirmPassword,
  }) {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.post<Map<String, dynamic>>(
        AuthEndpoints.resetPasswordComplete,
        data: {
          'email': email,
          'password': password,
          'confirmPassword': confirmPassword,
        },
      );
      return ApiResult.success(
        data: SimpleResponse.fromJson(response.data!),
      );
    });
  }

  @override
  Future<ApiResult<SimpleResponse>> signUp({
    required String email,
    required String fullname,
    required String password,
  }) {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.post<Map<String, dynamic>>(
        AuthEndpoints.signup,
        data: {
          'email': email,
          'fullName': fullname,
          'password': password,
        },
      );
      return ApiResult.success(
        data: SimpleResponse.fromJson(response.data!),
      );
    });
  }

  @override
  Future<ApiResult<SimpleResponse>> verifyPasswordReset({
    required String email,
    required String code,
  }) {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.post<Map<String, dynamic>>(
        AuthEndpoints.verifyResetPasswordCode,
        data: {
          'email': email,
          'code': int.parse(code),
        },
      );
      return ApiResult.success(
        data: SimpleResponse.fromJson(response.data!),
      );
    });
  }

  @override
  Future<ApiResult<AuthResponse>> verifySignup({
    required String email,
    required String code,
  }) {
    return run(() async {
      final client = getIt<HttpService>().client();
      final response = await client.post<Map<String, dynamic>>(
        AuthEndpoints.signupVerify,
        data: {
          'email': email,
          'code': int.parse(code),
        },
      );
      final token = response.data?['accessToken'] as String?;
      if (token != null && token.isNotEmpty) {
        await getIt<AppPreferences>().saveAccessToken(token);
      }
      return ApiResult.success(
        data: AuthResponse.fromJson(response.data!),
      );
    });
  }
}
