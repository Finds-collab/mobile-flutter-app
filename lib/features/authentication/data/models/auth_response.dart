import 'package:flutter_boilerplate/core/data/models/remote/base_remote_data.dart';
import 'package:flutter_boilerplate/core/data/models/user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_response.freezed.dart';
part 'auth_response.g.dart';

@freezed
sealed class AuthResponse extends BaseRemoteData with _$AuthResponse {
  const factory AuthResponse({
    bool? success,
    User? user,
  }) = _AuthResponse;

  const AuthResponse._();

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);
}
