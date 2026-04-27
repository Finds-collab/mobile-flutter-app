part of 'auth_cubit.dart';

enum AuthStatus {
  initial,
  unAuthenticated,
  authenticated,
}

class AuthState extends Equatable {
  const AuthState._({
    this.status = AuthStatus.initial,
    this.user = const User(),
  });

  const AuthState.initial() : this._();

  const AuthState.unAuthenticated()
      : this._(status: AuthStatus.unAuthenticated);

  const AuthState.authenticated(User user)
      : this._(status: AuthStatus.authenticated, user: user);

  const AuthState.updatedUser(User user) : this._(user: user);

  final AuthStatus status;
  final User user;

  @override
  List<Object> get props => [status, user];
}
