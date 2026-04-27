// Local data operations for authentication
import 'package:flutter_boilerplate/core/data/models/user.dart';
import 'package:flutter_boilerplate/core/utils/preferences/app_preferences.dart';
import 'package:injectable/injectable.dart';

abstract class AuthenticationLocalDataSource {
  Future<void> saveUser(User user);
  Future<void> saveAccessToken(String token);

  User? get localUser;

  Future<void> logout();
}

@Injectable(as: AuthenticationLocalDataSource)
class AuthenticationLocalDataSourceImpl
    implements AuthenticationLocalDataSource {
  AuthenticationLocalDataSourceImpl(this._appPreferences);

  final AppPreferences _appPreferences;
  @override
  User? get localUser => _appPreferences.currentUser;

  @override
  Future<void> saveUser(User user) => _appPreferences.saveCurrentUser(user);

  @override
  Future<void> saveAccessToken(String token) => _appPreferences.saveAccessToken(token);

  @override
  Future<void> logout() async {
    await _appPreferences.clearData();
  }
}
