import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:cookie_jar/cookie_jar.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_boilerplate/core/data/models/user.dart';
import 'package:flutter_boilerplate/core/di/injector.dart';
import 'package:flutter_boilerplate/core/utils/environment/environment.dart';
import 'package:flutter_boilerplate/features/authentication/data/repositories/index.dart';
import 'package:injectable/injectable.dart' hide Environment;

part 'auth_state.dart';

@Injectable()
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._authenticationRepository) : super(const AuthState.initial());

  final AuthenticationRepository _authenticationRepository;

  void onAppStarted() {
    // Run auth check with strict timeout to prevent hanging
    checkAndLogoutIfExpired()
        .timeout(
          const Duration(seconds: 3),
          onTimeout: () {
            log('onAppStarted timed out, emitting unauthenticated');
            emit(const AuthState.unAuthenticated());
          },
        )
        .catchError((Object error, StackTrace stackTrace) {
      log('Critical error in onAppStarted: $error',
          error: error, stackTrace: stackTrace);
      // Always emit unauthenticated on error to prevent hanging
      emit(const AuthState.unAuthenticated());
    });
  }

  void onLogin() {
    final user = _authenticationRepository.localUser!;
    emit(AuthState.authenticated(user));
  }

  void onLogout() {
    _authenticationRepository.logout();
    emit(const AuthState.unAuthenticated());
  }

  void onUpdateUser() {
    final user = _authenticationRepository.localUser!;
    emit(AuthState.updatedUser(user));
  }

  Future<bool> isAuthTokenExpired(Uri uri) async {
    if (!Environment().config.useCookieSession) {
      return false;
    }
    try {
      final cookieJar = getIt<CookieJar>() as PersistCookieJar;
      final cookies = await cookieJar.loadForRequest(uri);
      log('Cookies: $cookies');

      if (cookies.isEmpty) return true;

      for (final cookie in cookies) {
        log('Cookie: ${cookie.name}');
        if (cookie.name == 'au_t') {
          if (cookie.expires != null) {
            final now = DateTime.now();
            log('Remaining time: ${cookie.expires!.difference(now)}');
            if (cookie.expires!.isBefore(now)) {
              return true; // Token has expired
            }
          }
        }
      }
      return false; // Token is still valid
    } catch (e) {
      log('Error checking token expiration: $e');
      return true; // Assume expired on error
    }
  }

  Future<void> checkAndLogoutIfExpired() async {
    try {
      // Quick check: if no local user, immediately emit unauthenticated
      final localUser = _authenticationRepository.localUser;
      if (localUser == null) {
        log('No local user found, emitting unauthenticated');
        emit(const AuthState.unAuthenticated());
        return;
      }

      // Proxy auth mode can be token/header based and not cookie based.
      // In that mode, trust local user and defer auth validity to API responses.
      if (!Environment().config.useCookieSession) {
        emit(AuthState.authenticated(localUser));
        return;
      }

      // If we have a local user, check if cookie session is expired
      try {
        final cookieJar = getIt<CookieJar>() as PersistCookieJar;
        final apiUrl = Uri.parse(Environment().config.apiHost);

        // Add timeout to prevent hanging - very short timeout
        final expired = await isAuthTokenExpired(apiUrl)
            .timeout(const Duration(seconds: 2), onTimeout: () {
          log('Auth check timed out, assuming expired');
          return true; // Assume expired on timeout
        });

        if (expired) {
          // Clear cookies
          try {
            await cookieJar.deleteAll().timeout(const Duration(seconds: 1));
          } catch (e) {
            log('Error clearing cookies: $e');
          }
          onLogout();
        } else {
          emit(AuthState.authenticated(localUser));
        }
      } catch (e) {
        log('Error checking token, using local user: $e');
        // If token check fails, trust local user
        emit(AuthState.authenticated(localUser));
      }
    } catch (e, stackTrace) {
      log('Error in checkAndLogoutIfExpired: $e',
          error: e, stackTrace: stackTrace);
      // On any error, default to unauthenticated state
      emit(const AuthState.unAuthenticated());
    }
  }
}
