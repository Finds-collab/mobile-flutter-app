// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'simple_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SimpleResponse {
  @JsonKey(name: 'status')
  bool? get status;
  @JsonKey(name: 'message')
  String? get message;

  /// Create a copy of SimpleResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SimpleResponseCopyWith<SimpleResponse> get copyWith =>
      _$SimpleResponseCopyWithImpl<SimpleResponse>(
          this as SimpleResponse, _$identity);

  /// Serializes this SimpleResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SimpleResponse &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @override
  String toString() {
    return 'SimpleResponse(status: $status, message: $message)';
  }
}

/// @nodoc
abstract mixin class $SimpleResponseCopyWith<$Res> {
  factory $SimpleResponseCopyWith(
          SimpleResponse value, $Res Function(SimpleResponse) _then) =
      _$SimpleResponseCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'status') bool? status,
      @JsonKey(name: 'message') String? message});
}

/// @nodoc
class _$SimpleResponseCopyWithImpl<$Res>
    implements $SimpleResponseCopyWith<$Res> {
  _$SimpleResponseCopyWithImpl(this._self, this._then);

  final SimpleResponse _self;
  final $Res Function(SimpleResponse) _then;

  /// Create a copy of SimpleResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
  }) {
    return _then(_self.copyWith(
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _SimpleResponse extends SimpleResponse {
  _SimpleResponse(
      {@JsonKey(name: 'status') this.status,
      @JsonKey(name: 'message') this.message})
      : super._();
  factory _SimpleResponse.fromJson(Map<String, dynamic> json) =>
      _$SimpleResponseFromJson(json);

  @override
  @JsonKey(name: 'status')
  final bool? status;
  @override
  @JsonKey(name: 'message')
  final String? message;

  /// Create a copy of SimpleResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SimpleResponseCopyWith<_SimpleResponse> get copyWith =>
      __$SimpleResponseCopyWithImpl<_SimpleResponse>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SimpleResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SimpleResponse &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, message);

  @override
  String toString() {
    return 'SimpleResponse(status: $status, message: $message)';
  }
}

/// @nodoc
abstract mixin class _$SimpleResponseCopyWith<$Res>
    implements $SimpleResponseCopyWith<$Res> {
  factory _$SimpleResponseCopyWith(
          _SimpleResponse value, $Res Function(_SimpleResponse) _then) =
      __$SimpleResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'status') bool? status,
      @JsonKey(name: 'message') String? message});
}

/// @nodoc
class __$SimpleResponseCopyWithImpl<$Res>
    implements _$SimpleResponseCopyWith<$Res> {
  __$SimpleResponseCopyWithImpl(this._self, this._then);

  final _SimpleResponse _self;
  final $Res Function(_SimpleResponse) _then;

  /// Create a copy of SimpleResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
  }) {
    return _then(_SimpleResponse(
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool?,
      message: freezed == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
