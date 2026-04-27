// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_finds_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SavedFindsState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SavedFindsState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SavedFindsState()';
  }
}

/// @nodoc
class $SavedFindsStateCopyWith<$Res> {
  $SavedFindsStateCopyWith(
      SavedFindsState _, $Res Function(SavedFindsState) __);
}

/// @nodoc

class Initial implements SavedFindsState {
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
    return 'SavedFindsState.initial()';
  }
}

/// @nodoc

class Loading implements SavedFindsState {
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
    return 'SavedFindsState.loading()';
  }
}

/// @nodoc

class Data implements SavedFindsState {
  const Data({required this.savedItemsResponse});

  final SavedItemsResponse savedItemsResponse;

  /// Create a copy of SavedFindsState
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
            (identical(other.savedItemsResponse, savedItemsResponse) ||
                other.savedItemsResponse == savedItemsResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, savedItemsResponse);

  @override
  String toString() {
    return 'SavedFindsState.data(savedItemsResponse: $savedItemsResponse)';
  }
}

/// @nodoc
abstract mixin class $DataCopyWith<$Res>
    implements $SavedFindsStateCopyWith<$Res> {
  factory $DataCopyWith(Data value, $Res Function(Data) _then) =
      _$DataCopyWithImpl;
  @useResult
  $Res call({SavedItemsResponse savedItemsResponse});

  $SavedItemsResponseCopyWith<$Res> get savedItemsResponse;
}

/// @nodoc
class _$DataCopyWithImpl<$Res> implements $DataCopyWith<$Res> {
  _$DataCopyWithImpl(this._self, this._then);

  final Data _self;
  final $Res Function(Data) _then;

  /// Create a copy of SavedFindsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? savedItemsResponse = null,
  }) {
    return _then(Data(
      savedItemsResponse: null == savedItemsResponse
          ? _self.savedItemsResponse
          : savedItemsResponse // ignore: cast_nullable_to_non_nullable
              as SavedItemsResponse,
    ));
  }

  /// Create a copy of SavedFindsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SavedItemsResponseCopyWith<$Res> get savedItemsResponse {
    return $SavedItemsResponseCopyWith<$Res>(_self.savedItemsResponse, (value) {
      return _then(_self.copyWith(savedItemsResponse: value));
    });
  }
}

/// @nodoc

class Error implements SavedFindsState {
  const Error(this.error);

  final String error;

  /// Create a copy of SavedFindsState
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
    return 'SavedFindsState.error(error: $error)';
  }
}

/// @nodoc
abstract mixin class $ErrorCopyWith<$Res>
    implements $SavedFindsStateCopyWith<$Res> {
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

  /// Create a copy of SavedFindsState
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
