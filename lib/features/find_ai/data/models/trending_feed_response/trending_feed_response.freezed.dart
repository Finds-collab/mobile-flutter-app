// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trending_feed_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrendingFeedResponse {
  Range? get range;
  CompareTo? get compareTo;
  List<Item>? get items;

  /// Create a copy of TrendingFeedResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TrendingFeedResponseCopyWith<TrendingFeedResponse> get copyWith =>
      _$TrendingFeedResponseCopyWithImpl<TrendingFeedResponse>(
          this as TrendingFeedResponse, _$identity);

  /// Serializes this TrendingFeedResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TrendingFeedResponse &&
            (identical(other.range, range) || other.range == range) &&
            (identical(other.compareTo, compareTo) ||
                other.compareTo == compareTo) &&
            const DeepCollectionEquality().equals(other.items, items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, range, compareTo,
      const DeepCollectionEquality().hash(items));

  @override
  String toString() {
    return 'TrendingFeedResponse(range: $range, compareTo: $compareTo, items: $items)';
  }
}

/// @nodoc
abstract mixin class $TrendingFeedResponseCopyWith<$Res> {
  factory $TrendingFeedResponseCopyWith(TrendingFeedResponse value,
          $Res Function(TrendingFeedResponse) _then) =
      _$TrendingFeedResponseCopyWithImpl;
  @useResult
  $Res call({Range? range, CompareTo? compareTo, List<Item>? items});

  $RangeCopyWith<$Res>? get range;
  $CompareToCopyWith<$Res>? get compareTo;
}

/// @nodoc
class _$TrendingFeedResponseCopyWithImpl<$Res>
    implements $TrendingFeedResponseCopyWith<$Res> {
  _$TrendingFeedResponseCopyWithImpl(this._self, this._then);

  final TrendingFeedResponse _self;
  final $Res Function(TrendingFeedResponse) _then;

  /// Create a copy of TrendingFeedResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? range = freezed,
    Object? compareTo = freezed,
    Object? items = freezed,
  }) {
    return _then(_self.copyWith(
      range: freezed == range
          ? _self.range
          : range // ignore: cast_nullable_to_non_nullable
              as Range?,
      compareTo: freezed == compareTo
          ? _self.compareTo
          : compareTo // ignore: cast_nullable_to_non_nullable
              as CompareTo?,
      items: freezed == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Item>?,
    ));
  }

  /// Create a copy of TrendingFeedResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RangeCopyWith<$Res>? get range {
    if (_self.range == null) {
      return null;
    }

    return $RangeCopyWith<$Res>(_self.range!, (value) {
      return _then(_self.copyWith(range: value));
    });
  }

  /// Create a copy of TrendingFeedResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CompareToCopyWith<$Res>? get compareTo {
    if (_self.compareTo == null) {
      return null;
    }

    return $CompareToCopyWith<$Res>(_self.compareTo!, (value) {
      return _then(_self.copyWith(compareTo: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _TrendingFeedResponse implements TrendingFeedResponse {
  _TrendingFeedResponse({this.range, this.compareTo, final List<Item>? items})
      : _items = items;
  factory _TrendingFeedResponse.fromJson(Map<String, dynamic> json) =>
      _$TrendingFeedResponseFromJson(json);

  @override
  final Range? range;
  @override
  final CompareTo? compareTo;
  final List<Item>? _items;
  @override
  List<Item>? get items {
    final value = _items;
    if (value == null) return null;
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of TrendingFeedResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TrendingFeedResponseCopyWith<_TrendingFeedResponse> get copyWith =>
      __$TrendingFeedResponseCopyWithImpl<_TrendingFeedResponse>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TrendingFeedResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TrendingFeedResponse &&
            (identical(other.range, range) || other.range == range) &&
            (identical(other.compareTo, compareTo) ||
                other.compareTo == compareTo) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, range, compareTo,
      const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'TrendingFeedResponse(range: $range, compareTo: $compareTo, items: $items)';
  }
}

/// @nodoc
abstract mixin class _$TrendingFeedResponseCopyWith<$Res>
    implements $TrendingFeedResponseCopyWith<$Res> {
  factory _$TrendingFeedResponseCopyWith(_TrendingFeedResponse value,
          $Res Function(_TrendingFeedResponse) _then) =
      __$TrendingFeedResponseCopyWithImpl;
  @override
  @useResult
  $Res call({Range? range, CompareTo? compareTo, List<Item>? items});

  @override
  $RangeCopyWith<$Res>? get range;
  @override
  $CompareToCopyWith<$Res>? get compareTo;
}

/// @nodoc
class __$TrendingFeedResponseCopyWithImpl<$Res>
    implements _$TrendingFeedResponseCopyWith<$Res> {
  __$TrendingFeedResponseCopyWithImpl(this._self, this._then);

  final _TrendingFeedResponse _self;
  final $Res Function(_TrendingFeedResponse) _then;

  /// Create a copy of TrendingFeedResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? range = freezed,
    Object? compareTo = freezed,
    Object? items = freezed,
  }) {
    return _then(_TrendingFeedResponse(
      range: freezed == range
          ? _self.range
          : range // ignore: cast_nullable_to_non_nullable
              as Range?,
      compareTo: freezed == compareTo
          ? _self.compareTo
          : compareTo // ignore: cast_nullable_to_non_nullable
              as CompareTo?,
      items: freezed == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Item>?,
    ));
  }

  /// Create a copy of TrendingFeedResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RangeCopyWith<$Res>? get range {
    if (_self.range == null) {
      return null;
    }

    return $RangeCopyWith<$Res>(_self.range!, (value) {
      return _then(_self.copyWith(range: value));
    });
  }

  /// Create a copy of TrendingFeedResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CompareToCopyWith<$Res>? get compareTo {
    if (_self.compareTo == null) {
      return null;
    }

    return $CompareToCopyWith<$Res>(_self.compareTo!, (value) {
      return _then(_self.copyWith(compareTo: value));
    });
  }
}

// dart format on
