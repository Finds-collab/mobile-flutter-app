// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trend.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Trend {
  int? get count;
  int? get growthPct;

  /// Create a copy of Trend
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TrendCopyWith<Trend> get copyWith =>
      _$TrendCopyWithImpl<Trend>(this as Trend, _$identity);

  /// Serializes this Trend to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Trend &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.growthPct, growthPct) ||
                other.growthPct == growthPct));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count, growthPct);

  @override
  String toString() {
    return 'Trend(count: $count, growthPct: $growthPct)';
  }
}

/// @nodoc
abstract mixin class $TrendCopyWith<$Res> {
  factory $TrendCopyWith(Trend value, $Res Function(Trend) _then) =
      _$TrendCopyWithImpl;
  @useResult
  $Res call({int? count, int? growthPct});
}

/// @nodoc
class _$TrendCopyWithImpl<$Res> implements $TrendCopyWith<$Res> {
  _$TrendCopyWithImpl(this._self, this._then);

  final Trend _self;
  final $Res Function(Trend) _then;

  /// Create a copy of Trend
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = freezed,
    Object? growthPct = freezed,
  }) {
    return _then(_self.copyWith(
      count: freezed == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int?,
      growthPct: freezed == growthPct
          ? _self.growthPct
          : growthPct // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Trend implements Trend {
  _Trend({this.count, this.growthPct});
  factory _Trend.fromJson(Map<String, dynamic> json) => _$TrendFromJson(json);

  @override
  final int? count;
  @override
  final int? growthPct;

  /// Create a copy of Trend
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TrendCopyWith<_Trend> get copyWith =>
      __$TrendCopyWithImpl<_Trend>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TrendToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Trend &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.growthPct, growthPct) ||
                other.growthPct == growthPct));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count, growthPct);

  @override
  String toString() {
    return 'Trend(count: $count, growthPct: $growthPct)';
  }
}

/// @nodoc
abstract mixin class _$TrendCopyWith<$Res> implements $TrendCopyWith<$Res> {
  factory _$TrendCopyWith(_Trend value, $Res Function(_Trend) _then) =
      __$TrendCopyWithImpl;
  @override
  @useResult
  $Res call({int? count, int? growthPct});
}

/// @nodoc
class __$TrendCopyWithImpl<$Res> implements _$TrendCopyWith<$Res> {
  __$TrendCopyWithImpl(this._self, this._then);

  final _Trend _self;
  final $Res Function(_Trend) _then;

  /// Create a copy of Trend
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? count = freezed,
    Object? growthPct = freezed,
  }) {
    return _then(_Trend(
      count: freezed == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int?,
      growthPct: freezed == growthPct
          ? _self.growthPct
          : growthPct // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
