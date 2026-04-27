// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stylists_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StylistsResponse {
  bool? get success;
  int? get page;
  int? get limit;
  int? get total;
  List<Item>? get items;

  /// Create a copy of StylistsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StylistsResponseCopyWith<StylistsResponse> get copyWith =>
      _$StylistsResponseCopyWithImpl<StylistsResponse>(
          this as StylistsResponse, _$identity);

  /// Serializes this StylistsResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StylistsResponse &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.total, total) || other.total == total) &&
            const DeepCollectionEquality().equals(other.items, items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, page, limit, total,
      const DeepCollectionEquality().hash(items));

  @override
  String toString() {
    return 'StylistsResponse(success: $success, page: $page, limit: $limit, total: $total, items: $items)';
  }
}

/// @nodoc
abstract mixin class $StylistsResponseCopyWith<$Res> {
  factory $StylistsResponseCopyWith(
          StylistsResponse value, $Res Function(StylistsResponse) _then) =
      _$StylistsResponseCopyWithImpl;
  @useResult
  $Res call(
      {bool? success, int? page, int? limit, int? total, List<Item>? items});
}

/// @nodoc
class _$StylistsResponseCopyWithImpl<$Res>
    implements $StylistsResponseCopyWith<$Res> {
  _$StylistsResponseCopyWithImpl(this._self, this._then);

  final StylistsResponse _self;
  final $Res Function(StylistsResponse) _then;

  /// Create a copy of StylistsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = freezed,
    Object? page = freezed,
    Object? limit = freezed,
    Object? total = freezed,
    Object? items = freezed,
  }) {
    return _then(_self.copyWith(
      success: freezed == success
          ? _self.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      page: freezed == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      limit: freezed == limit
          ? _self.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
      total: freezed == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as int?,
      items: freezed == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Item>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _StylistsResponse implements StylistsResponse {
  _StylistsResponse(
      {this.success,
      this.page,
      this.limit,
      this.total,
      final List<Item>? items})
      : _items = items;
  factory _StylistsResponse.fromJson(Map<String, dynamic> json) =>
      _$StylistsResponseFromJson(json);

  @override
  final bool? success;
  @override
  final int? page;
  @override
  final int? limit;
  @override
  final int? total;
  final List<Item>? _items;
  @override
  List<Item>? get items {
    final value = _items;
    if (value == null) return null;
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of StylistsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StylistsResponseCopyWith<_StylistsResponse> get copyWith =>
      __$StylistsResponseCopyWithImpl<_StylistsResponse>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$StylistsResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StylistsResponse &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.total, total) || other.total == total) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, page, limit, total,
      const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'StylistsResponse(success: $success, page: $page, limit: $limit, total: $total, items: $items)';
  }
}

/// @nodoc
abstract mixin class _$StylistsResponseCopyWith<$Res>
    implements $StylistsResponseCopyWith<$Res> {
  factory _$StylistsResponseCopyWith(
          _StylistsResponse value, $Res Function(_StylistsResponse) _then) =
      __$StylistsResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool? success, int? page, int? limit, int? total, List<Item>? items});
}

/// @nodoc
class __$StylistsResponseCopyWithImpl<$Res>
    implements _$StylistsResponseCopyWith<$Res> {
  __$StylistsResponseCopyWithImpl(this._self, this._then);

  final _StylistsResponse _self;
  final $Res Function(_StylistsResponse) _then;

  /// Create a copy of StylistsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? success = freezed,
    Object? page = freezed,
    Object? limit = freezed,
    Object? total = freezed,
    Object? items = freezed,
  }) {
    return _then(_StylistsResponse(
      success: freezed == success
          ? _self.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      page: freezed == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      limit: freezed == limit
          ? _self.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
      total: freezed == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as int?,
      items: freezed == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Item>?,
    ));
  }
}

// dart format on
