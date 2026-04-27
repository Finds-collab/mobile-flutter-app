// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_items_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SavedItemsResponse {
  bool? get success;
  List<Item>? get items;

  /// Create a copy of SavedItemsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SavedItemsResponseCopyWith<SavedItemsResponse> get copyWith =>
      _$SavedItemsResponseCopyWithImpl<SavedItemsResponse>(
          this as SavedItemsResponse, _$identity);

  /// Serializes this SavedItemsResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SavedItemsResponse &&
            (identical(other.success, success) || other.success == success) &&
            const DeepCollectionEquality().equals(other.items, items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, success, const DeepCollectionEquality().hash(items));

  @override
  String toString() {
    return 'SavedItemsResponse(success: $success, items: $items)';
  }
}

/// @nodoc
abstract mixin class $SavedItemsResponseCopyWith<$Res> {
  factory $SavedItemsResponseCopyWith(
          SavedItemsResponse value, $Res Function(SavedItemsResponse) _then) =
      _$SavedItemsResponseCopyWithImpl;
  @useResult
  $Res call({bool? success, List<Item>? items});
}

/// @nodoc
class _$SavedItemsResponseCopyWithImpl<$Res>
    implements $SavedItemsResponseCopyWith<$Res> {
  _$SavedItemsResponseCopyWithImpl(this._self, this._then);

  final SavedItemsResponse _self;
  final $Res Function(SavedItemsResponse) _then;

  /// Create a copy of SavedItemsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = freezed,
    Object? items = freezed,
  }) {
    return _then(_self.copyWith(
      success: freezed == success
          ? _self.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      items: freezed == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Item>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _SavedItemsResponse implements SavedItemsResponse {
  _SavedItemsResponse({this.success, final List<Item>? items}) : _items = items;
  factory _SavedItemsResponse.fromJson(Map<String, dynamic> json) =>
      _$SavedItemsResponseFromJson(json);

  @override
  final bool? success;
  final List<Item>? _items;
  @override
  List<Item>? get items {
    final value = _items;
    if (value == null) return null;
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of SavedItemsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SavedItemsResponseCopyWith<_SavedItemsResponse> get copyWith =>
      __$SavedItemsResponseCopyWithImpl<_SavedItemsResponse>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SavedItemsResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SavedItemsResponse &&
            (identical(other.success, success) || other.success == success) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, success, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'SavedItemsResponse(success: $success, items: $items)';
  }
}

/// @nodoc
abstract mixin class _$SavedItemsResponseCopyWith<$Res>
    implements $SavedItemsResponseCopyWith<$Res> {
  factory _$SavedItemsResponseCopyWith(
          _SavedItemsResponse value, $Res Function(_SavedItemsResponse) _then) =
      __$SavedItemsResponseCopyWithImpl;
  @override
  @useResult
  $Res call({bool? success, List<Item>? items});
}

/// @nodoc
class __$SavedItemsResponseCopyWithImpl<$Res>
    implements _$SavedItemsResponseCopyWith<$Res> {
  __$SavedItemsResponseCopyWithImpl(this._self, this._then);

  final _SavedItemsResponse _self;
  final $Res Function(_SavedItemsResponse) _then;

  /// Create a copy of SavedItemsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? success = freezed,
    Object? items = freezed,
  }) {
    return _then(_SavedItemsResponse(
      success: freezed == success
          ? _self.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      items: freezed == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Item>?,
    ));
  }
}

// dart format on
