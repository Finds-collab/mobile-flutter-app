// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_finds_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MyFindsResponse {
  bool? get success;
  List<Item>? get items;
  String? get nextCursor;

  /// Create a copy of MyFindsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MyFindsResponseCopyWith<MyFindsResponse> get copyWith =>
      _$MyFindsResponseCopyWithImpl<MyFindsResponse>(
          this as MyFindsResponse, _$identity);

  /// Serializes this MyFindsResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MyFindsResponse &&
            (identical(other.success, success) || other.success == success) &&
            const DeepCollectionEquality().equals(other.items, items) &&
            (identical(other.nextCursor, nextCursor) ||
                other.nextCursor == nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success,
      const DeepCollectionEquality().hash(items), nextCursor);

  @override
  String toString() {
    return 'MyFindsResponse(success: $success, items: $items, nextCursor: $nextCursor)';
  }
}

/// @nodoc
abstract mixin class $MyFindsResponseCopyWith<$Res> {
  factory $MyFindsResponseCopyWith(
          MyFindsResponse value, $Res Function(MyFindsResponse) _then) =
      _$MyFindsResponseCopyWithImpl;
  @useResult
  $Res call({bool? success, List<Item>? items, String? nextCursor});
}

/// @nodoc
class _$MyFindsResponseCopyWithImpl<$Res>
    implements $MyFindsResponseCopyWith<$Res> {
  _$MyFindsResponseCopyWithImpl(this._self, this._then);

  final MyFindsResponse _self;
  final $Res Function(MyFindsResponse) _then;

  /// Create a copy of MyFindsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = freezed,
    Object? items = freezed,
    Object? nextCursor = freezed,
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
      nextCursor: freezed == nextCursor
          ? _self.nextCursor
          : nextCursor // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _MyFindsResponse implements MyFindsResponse {
  _MyFindsResponse({this.success, final List<Item>? items, this.nextCursor})
      : _items = items;
  factory _MyFindsResponse.fromJson(Map<String, dynamic> json) =>
      _$MyFindsResponseFromJson(json);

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

  @override
  final String? nextCursor;

  /// Create a copy of MyFindsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MyFindsResponseCopyWith<_MyFindsResponse> get copyWith =>
      __$MyFindsResponseCopyWithImpl<_MyFindsResponse>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MyFindsResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MyFindsResponse &&
            (identical(other.success, success) || other.success == success) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.nextCursor, nextCursor) ||
                other.nextCursor == nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success,
      const DeepCollectionEquality().hash(_items), nextCursor);

  @override
  String toString() {
    return 'MyFindsResponse(success: $success, items: $items, nextCursor: $nextCursor)';
  }
}

/// @nodoc
abstract mixin class _$MyFindsResponseCopyWith<$Res>
    implements $MyFindsResponseCopyWith<$Res> {
  factory _$MyFindsResponseCopyWith(
          _MyFindsResponse value, $Res Function(_MyFindsResponse) _then) =
      __$MyFindsResponseCopyWithImpl;
  @override
  @useResult
  $Res call({bool? success, List<Item>? items, String? nextCursor});
}

/// @nodoc
class __$MyFindsResponseCopyWithImpl<$Res>
    implements _$MyFindsResponseCopyWith<$Res> {
  __$MyFindsResponseCopyWithImpl(this._self, this._then);

  final _MyFindsResponse _self;
  final $Res Function(_MyFindsResponse) _then;

  /// Create a copy of MyFindsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? success = freezed,
    Object? items = freezed,
    Object? nextCursor = freezed,
  }) {
    return _then(_MyFindsResponse(
      success: freezed == success
          ? _self.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool?,
      items: freezed == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Item>?,
      nextCursor: freezed == nextCursor
          ? _self.nextCursor
          : nextCursor // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
