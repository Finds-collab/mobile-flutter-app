// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'compare_to.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CompareTo {
  DateTime? get start;
  DateTime? get end;
  int? get days;

  /// Create a copy of CompareTo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CompareToCopyWith<CompareTo> get copyWith =>
      _$CompareToCopyWithImpl<CompareTo>(this as CompareTo, _$identity);

  /// Serializes this CompareTo to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CompareTo &&
            (identical(other.start, start) || other.start == start) &&
            (identical(other.end, end) || other.end == end) &&
            (identical(other.days, days) || other.days == days));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, start, end, days);

  @override
  String toString() {
    return 'CompareTo(start: $start, end: $end, days: $days)';
  }
}

/// @nodoc
abstract mixin class $CompareToCopyWith<$Res> {
  factory $CompareToCopyWith(CompareTo value, $Res Function(CompareTo) _then) =
      _$CompareToCopyWithImpl;
  @useResult
  $Res call({DateTime? start, DateTime? end, int? days});
}

/// @nodoc
class _$CompareToCopyWithImpl<$Res> implements $CompareToCopyWith<$Res> {
  _$CompareToCopyWithImpl(this._self, this._then);

  final CompareTo _self;
  final $Res Function(CompareTo) _then;

  /// Create a copy of CompareTo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? start = freezed,
    Object? end = freezed,
    Object? days = freezed,
  }) {
    return _then(_self.copyWith(
      start: freezed == start
          ? _self.start
          : start // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      end: freezed == end
          ? _self.end
          : end // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      days: freezed == days
          ? _self.days
          : days // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _CompareTo implements CompareTo {
  _CompareTo({this.start, this.end, this.days});
  factory _CompareTo.fromJson(Map<String, dynamic> json) =>
      _$CompareToFromJson(json);

  @override
  final DateTime? start;
  @override
  final DateTime? end;
  @override
  final int? days;

  /// Create a copy of CompareTo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CompareToCopyWith<_CompareTo> get copyWith =>
      __$CompareToCopyWithImpl<_CompareTo>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CompareToToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CompareTo &&
            (identical(other.start, start) || other.start == start) &&
            (identical(other.end, end) || other.end == end) &&
            (identical(other.days, days) || other.days == days));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, start, end, days);

  @override
  String toString() {
    return 'CompareTo(start: $start, end: $end, days: $days)';
  }
}

/// @nodoc
abstract mixin class _$CompareToCopyWith<$Res>
    implements $CompareToCopyWith<$Res> {
  factory _$CompareToCopyWith(
          _CompareTo value, $Res Function(_CompareTo) _then) =
      __$CompareToCopyWithImpl;
  @override
  @useResult
  $Res call({DateTime? start, DateTime? end, int? days});
}

/// @nodoc
class __$CompareToCopyWithImpl<$Res> implements _$CompareToCopyWith<$Res> {
  __$CompareToCopyWithImpl(this._self, this._then);

  final _CompareTo _self;
  final $Res Function(_CompareTo) _then;

  /// Create a copy of CompareTo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? start = freezed,
    Object? end = freezed,
    Object? days = freezed,
  }) {
    return _then(_CompareTo(
      start: freezed == start
          ? _self.start
          : start // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      end: freezed == end
          ? _self.end
          : end // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      days: freezed == days
          ? _self.days
          : days // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
