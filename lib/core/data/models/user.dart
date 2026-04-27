import 'package:flutter_boilerplate/core/data/models/remote/base_remote_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
sealed class User extends BaseRemoteData with _$User {
  const factory User({
    String? id,
    String? email,
    String? password,
    String? fullName,
    int? v,
  }) = _User;

  const User._();

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
