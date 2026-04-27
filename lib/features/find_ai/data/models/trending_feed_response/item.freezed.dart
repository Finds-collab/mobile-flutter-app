// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Item {
  String? get id;
  String? get scanId;
  String? get clothingId;
  String? get image;
  String? get title;
  String? get brand;
  String? get href;
  String? get cta;
  String? get tag;
  bool? get sponsored;
  Trend? get trend;

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ItemCopyWith<Item> get copyWith =>
      _$ItemCopyWithImpl<Item>(this as Item, _$identity);

  /// Serializes this Item to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Item &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.scanId, scanId) || other.scanId == scanId) &&
            (identical(other.clothingId, clothingId) ||
                other.clothingId == clothingId) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.href, href) || other.href == href) &&
            (identical(other.cta, cta) || other.cta == cta) &&
            (identical(other.tag, tag) || other.tag == tag) &&
            (identical(other.sponsored, sponsored) ||
                other.sponsored == sponsored) &&
            (identical(other.trend, trend) || other.trend == trend));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, scanId, clothingId, image,
      title, brand, href, cta, tag, sponsored, trend);

  @override
  String toString() {
    return 'Item(id: $id, scanId: $scanId, clothingId: $clothingId, image: $image, title: $title, brand: $brand, href: $href, cta: $cta, tag: $tag, sponsored: $sponsored, trend: $trend)';
  }
}

/// @nodoc
abstract mixin class $ItemCopyWith<$Res> {
  factory $ItemCopyWith(Item value, $Res Function(Item) _then) =
      _$ItemCopyWithImpl;
  @useResult
  $Res call(
      {String? id,
      String? scanId,
      String? clothingId,
      String? image,
      String? title,
      String? brand,
      String? href,
      String? cta,
      String? tag,
      bool? sponsored,
      Trend? trend});

  $TrendCopyWith<$Res>? get trend;
}

/// @nodoc
class _$ItemCopyWithImpl<$Res> implements $ItemCopyWith<$Res> {
  _$ItemCopyWithImpl(this._self, this._then);

  final Item _self;
  final $Res Function(Item) _then;

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? scanId = freezed,
    Object? clothingId = freezed,
    Object? image = freezed,
    Object? title = freezed,
    Object? brand = freezed,
    Object? href = freezed,
    Object? cta = freezed,
    Object? tag = freezed,
    Object? sponsored = freezed,
    Object? trend = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      scanId: freezed == scanId
          ? _self.scanId
          : scanId // ignore: cast_nullable_to_non_nullable
              as String?,
      clothingId: freezed == clothingId
          ? _self.clothingId
          : clothingId // ignore: cast_nullable_to_non_nullable
              as String?,
      image: freezed == image
          ? _self.image
          : image // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      brand: freezed == brand
          ? _self.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String?,
      href: freezed == href
          ? _self.href
          : href // ignore: cast_nullable_to_non_nullable
              as String?,
      cta: freezed == cta
          ? _self.cta
          : cta // ignore: cast_nullable_to_non_nullable
              as String?,
      tag: freezed == tag
          ? _self.tag
          : tag // ignore: cast_nullable_to_non_nullable
              as String?,
      sponsored: freezed == sponsored
          ? _self.sponsored
          : sponsored // ignore: cast_nullable_to_non_nullable
              as bool?,
      trend: freezed == trend
          ? _self.trend
          : trend // ignore: cast_nullable_to_non_nullable
              as Trend?,
    ));
  }

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TrendCopyWith<$Res>? get trend {
    if (_self.trend == null) {
      return null;
    }

    return $TrendCopyWith<$Res>(_self.trend!, (value) {
      return _then(_self.copyWith(trend: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _Item implements Item {
  _Item(
      {this.id,
      this.scanId,
      this.clothingId,
      this.image,
      this.title,
      this.brand,
      this.href,
      this.cta,
      this.tag,
      this.sponsored,
      this.trend});
  factory _Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);

  @override
  final String? id;
  @override
  final String? scanId;
  @override
  final String? clothingId;
  @override
  final String? image;
  @override
  final String? title;
  @override
  final String? brand;
  @override
  final String? href;
  @override
  final String? cta;
  @override
  final String? tag;
  @override
  final bool? sponsored;
  @override
  final Trend? trend;

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ItemCopyWith<_Item> get copyWith =>
      __$ItemCopyWithImpl<_Item>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Item &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.scanId, scanId) || other.scanId == scanId) &&
            (identical(other.clothingId, clothingId) ||
                other.clothingId == clothingId) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.href, href) || other.href == href) &&
            (identical(other.cta, cta) || other.cta == cta) &&
            (identical(other.tag, tag) || other.tag == tag) &&
            (identical(other.sponsored, sponsored) ||
                other.sponsored == sponsored) &&
            (identical(other.trend, trend) || other.trend == trend));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, scanId, clothingId, image,
      title, brand, href, cta, tag, sponsored, trend);

  @override
  String toString() {
    return 'Item(id: $id, scanId: $scanId, clothingId: $clothingId, image: $image, title: $title, brand: $brand, href: $href, cta: $cta, tag: $tag, sponsored: $sponsored, trend: $trend)';
  }
}

/// @nodoc
abstract mixin class _$ItemCopyWith<$Res> implements $ItemCopyWith<$Res> {
  factory _$ItemCopyWith(_Item value, $Res Function(_Item) _then) =
      __$ItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? id,
      String? scanId,
      String? clothingId,
      String? image,
      String? title,
      String? brand,
      String? href,
      String? cta,
      String? tag,
      bool? sponsored,
      Trend? trend});

  @override
  $TrendCopyWith<$Res>? get trend;
}

/// @nodoc
class __$ItemCopyWithImpl<$Res> implements _$ItemCopyWith<$Res> {
  __$ItemCopyWithImpl(this._self, this._then);

  final _Item _self;
  final $Res Function(_Item) _then;

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? scanId = freezed,
    Object? clothingId = freezed,
    Object? image = freezed,
    Object? title = freezed,
    Object? brand = freezed,
    Object? href = freezed,
    Object? cta = freezed,
    Object? tag = freezed,
    Object? sponsored = freezed,
    Object? trend = freezed,
  }) {
    return _then(_Item(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      scanId: freezed == scanId
          ? _self.scanId
          : scanId // ignore: cast_nullable_to_non_nullable
              as String?,
      clothingId: freezed == clothingId
          ? _self.clothingId
          : clothingId // ignore: cast_nullable_to_non_nullable
              as String?,
      image: freezed == image
          ? _self.image
          : image // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      brand: freezed == brand
          ? _self.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String?,
      href: freezed == href
          ? _self.href
          : href // ignore: cast_nullable_to_non_nullable
              as String?,
      cta: freezed == cta
          ? _self.cta
          : cta // ignore: cast_nullable_to_non_nullable
              as String?,
      tag: freezed == tag
          ? _self.tag
          : tag // ignore: cast_nullable_to_non_nullable
              as String?,
      sponsored: freezed == sponsored
          ? _self.sponsored
          : sponsored // ignore: cast_nullable_to_non_nullable
              as bool?,
      trend: freezed == trend
          ? _self.trend
          : trend // ignore: cast_nullable_to_non_nullable
              as Trend?,
    ));
  }

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TrendCopyWith<$Res>? get trend {
    if (_self.trend == null) {
      return null;
    }

    return $TrendCopyWith<$Res>(_self.trend!, (value) {
      return _then(_self.copyWith(trend: value));
    });
  }
}

// dart format on
