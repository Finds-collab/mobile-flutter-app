// Repository implementation for authentication
import 'package:flutter_boilerplate/core/data/models/remote/simple_response.dart';
import 'package:flutter_boilerplate/core/data/models/user.dart';
import 'package:flutter_boilerplate/core/network/api_result.dart';
import 'package:flutter_boilerplate/features/authentication/data/data_sources/index.dart';
import 'package:flutter_boilerplate/features/authentication/data/models/auth_response.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class AuthenticationRepository
    implements AuthenticationLocalDataSource, AuthenticationRemoteDataSource {
  AuthenticationRepository(this.remoteDatasource, this.localDataSource);

  final AuthenticationRemoteDataSource remoteDatasource;
  final AuthenticationLocalDataSource localDataSource;

  @override
  User? get localUser => localDataSource.localUser;

  @override
  Future<ApiResult<AuthResponse>> login({
    required String email,
    required String password,
  }) async {
    final response =
        await remoteDatasource.login(email: email, password: password);
    if (response case Success(data: final data)) {
      await saveUser(data.user!);
    }
    return response;
  }

  @override
  Future<ApiResult<SimpleResponse>> requestPasswordReset({
    required String email,
  }) =>
      remoteDatasource.requestPasswordReset(email: email);

  @override
  Future<ApiResult<SimpleResponse>> resendSignupVerifyCode({
    required String email,
  }) =>
      remoteDatasource.resendSignupVerifyCode(email: email);

  @override
  Future<ApiResult<SimpleResponse>> resetPassword({
    required String email,
    required String password,
    required String confirmPassword,
  }) =>
      remoteDatasource.resetPassword(
        email: email,
        password: password,
        confirmPassword: confirmPassword,
      );

  @override
  Future<void> saveUser(User user) => localDataSource.saveUser(user);

  @override
  Future<void> saveAccessToken(String token) =>
      localDataSource.saveAccessToken(token);

  @override
  Future<ApiResult<SimpleResponse>> signUp({
    required String email,
    required String fullname,
    required String password,
  }) =>
      remoteDatasource.signUp(
        email: email,
        fullname: fullname,
        password: password,
      );

  @override
  Future<ApiResult<SimpleResponse>> verifyPasswordReset({
    required String email,
    required String code,
  }) =>
      remoteDatasource.verifyPasswordReset(email: email, code: code);

  @override
  Future<ApiResult<AuthResponse>> verifySignup({
    required String email,
    required String code,
  }) async {
    final response =
        await remoteDatasource.verifySignup(email: email, code: code);
    if (response case Success(data: final data)) {
      await saveUser(data.user!);
    }
    return response;
  }

  @override
  Future<void> logout() => localDataSource.logout();
}
