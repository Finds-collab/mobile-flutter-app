// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_finds_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MyFindsState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is MyFindsState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MyFindsState()';
  }
}

/// @nodoc
class $MyFindsStateCopyWith<$Res> {
  $MyFindsStateCopyWith(MyFindsState _, $Res Function(MyFindsState) __);
}

/// @nodoc

class Initial implements MyFindsState {
  const Initial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Initial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MyFindsState.initial()';
  }
}

/// @nodoc

class Loading implements MyFindsState {
  const Loading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Loading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MyFindsState.loading()';
  }
}

/// @nodoc

class Data implements MyFindsState {
  const Data({required this.myFindsResponse});

  final MyFindsResponse myFindsResponse;

  /// Create a copy of MyFindsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DataCopyWith<Data> get copyWith =>
      _$DataCopyWithImpl<Data>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Data &&
            (identical(other.myFindsResponse, myFindsResponse) ||
                other.myFindsResponse == myFindsResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, myFindsResponse);

  @override
  String toString() {
    return 'MyFindsState.data(myFindsResponse: $myFindsResponse)';
  }
}

/// @nodoc
abstract mixin class $DataCopyWith<$Res>
    implements $MyFindsStateCopyWith<$Res> {
  factory $DataCopyWith(Data value, $Res Function(Data) _then) =
      _$DataCopyWithImpl;
  @useResult
  $Res call({MyFindsResponse myFindsResponse});

  $MyFindsResponseCopyWith<$Res> get myFindsResponse;
}

/// @nodoc
class _$DataCopyWithImpl<$Res> implements $DataCopyWith<$Res> {
  _$DataCopyWithImpl(this._self, this._then);

  final Data _self;
  final $Res Function(Data) _then;

  /// Create a copy of MyFindsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? myFindsResponse = null,
  }) {
    return _then(Data(
      myFindsResponse: null == myFindsResponse
          ? _self.myFindsResponse
          : myFindsResponse // ignore: cast_nullable_to_non_nullable
              as MyFindsResponse,
    ));
  }

  /// Create a copy of MyFindsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MyFindsResponseCopyWith<$Res> get myFindsResponse {
    return $MyFindsResponseCopyWith<$Res>(_self.myFindsResponse, (value) {
      return _then(_self.copyWith(myFindsResponse: value));
    });
  }
}

/// @nodoc

class Error implements MyFindsState {
  const Error(this.error);

  final String error;

  /// Create a copy of MyFindsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ErrorCopyWith<Error> get copyWith =>
      _$ErrorCopyWithImpl<Error>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Error &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  @override
  String toString() {
    return 'MyFindsState.error(error: $error)';
  }
}

/// @nodoc
abstract mixin class $ErrorCopyWith<$Res>
    implements $MyFindsStateCopyWith<$Res> {
  factory $ErrorCopyWith(Error value, $Res Function(Error) _then) =
      _$ErrorCopyWithImpl;
  @useResult
  $Res call({String error});
}

/// @nodoc
class _$ErrorCopyWithImpl<$Res> implements $ErrorCopyWith<$Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error _self;
  final $Res Function(Error) _then;

  /// Create a copy of MyFindsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = null,
  }) {
    return _then(Error(
      null == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
