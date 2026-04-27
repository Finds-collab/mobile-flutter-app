// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trending_finds_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrendingFindsState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TrendingFindsState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TrendingFindsState()';
  }
}

/// @nodoc
class $TrendingFindsStateCopyWith<$Res> {
  $TrendingFindsStateCopyWith(
      TrendingFindsState _, $Res Function(TrendingFindsState) __);
}

/// @nodoc

class Initial implements TrendingFindsState {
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
    return 'TrendingFindsState.initial()';
  }
}

/// @nodoc

class Loading implements TrendingFindsState {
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
    return 'TrendingFindsState.loading()';
  }
}

/// @nodoc

class Data implements TrendingFindsState {
  const Data({required this.trendingFeedResponse});

  final TrendingFeedResponse trendingFeedResponse;

  /// Create a copy of TrendingFindsState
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
            (identical(other.trendingFeedResponse, trendingFeedResponse) ||
                other.trendingFeedResponse == trendingFeedResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, trendingFeedResponse);

  @override
  String toString() {
    return 'TrendingFindsState.data(trendingFeedResponse: $trendingFeedResponse)';
  }
}

/// @nodoc
abstract mixin class $DataCopyWith<$Res>
    implements $TrendingFindsStateCopyWith<$Res> {
  factory $DataCopyWith(Data value, $Res Function(Data) _then) =
      _$DataCopyWithImpl;
  @useResult
  $Res call({TrendingFeedResponse trendingFeedResponse});

  $TrendingFeedResponseCopyWith<$Res> get trendingFeedResponse;
}

/// @nodoc
class _$DataCopyWithImpl<$Res> implements $DataCopyWith<$Res> {
  _$DataCopyWithImpl(this._self, this._then);

  final Data _self;
  final $Res Function(Data) _then;

  /// Create a copy of TrendingFindsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? trendingFeedResponse = null,
  }) {
    return _then(Data(
      trendingFeedResponse: null == trendingFeedResponse
          ? _self.trendingFeedResponse
          : trendingFeedResponse // ignore: cast_nullable_to_non_nullable
              as TrendingFeedResponse,
    ));
  }

  /// Create a copy of TrendingFindsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TrendingFeedResponseCopyWith<$Res> get trendingFeedResponse {
    return $TrendingFeedResponseCopyWith<$Res>(_self.trendingFeedResponse,
        (value) {
      return _then(_self.copyWith(trendingFeedResponse: value));
    });
  }
}

/// @nodoc

class Error implements TrendingFindsState {
  const Error(this.error);

  final String error;

  /// Create a copy of TrendingFindsState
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
    return 'TrendingFindsState.error(error: $error)';
  }
}

/// @nodoc
abstract mixin class $ErrorCopyWith<$Res>
    implements $TrendingFindsStateCopyWith<$Res> {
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

  /// Create a copy of TrendingFindsState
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
