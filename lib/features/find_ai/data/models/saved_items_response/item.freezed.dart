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
  DateTime? get savedAt;
  DateTime? get createdAtScan;
  String? get label;
  String? get color;
  String? get gender;
  String? get brand;
  String? get title;
  String? get productName;
  String? get sellerName;
  String? get link;
  String? get image;
  String? get sourceImage;
  List<Point>? get points;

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
            (identical(other.savedAt, savedAt) || other.savedAt == savedAt) &&
            (identical(other.createdAtScan, createdAtScan) ||
                other.createdAtScan == createdAtScan) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.sellerName, sellerName) ||
                other.sellerName == sellerName) &&
            (identical(other.link, link) || other.link == link) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.sourceImage, sourceImage) ||
                other.sourceImage == sourceImage) &&
            const DeepCollectionEquality().equals(other.points, points));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      scanId,
      clothingId,
      savedAt,
      createdAtScan,
      label,
      color,
      gender,
      brand,
      title,
      productName,
      sellerName,
      link,
      image,
      sourceImage,
      const DeepCollectionEquality().hash(points));

  @override
  String toString() {
    return 'Item(id: $id, scanId: $scanId, clothingId: $clothingId, savedAt: $savedAt, createdAtScan: $createdAtScan, label: $label, color: $color, gender: $gender, brand: $brand, title: $title, productName: $productName, sellerName: $sellerName, link: $link, image: $image, sourceImage: $sourceImage, points: $points)';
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
      DateTime? savedAt,
      DateTime? createdAtScan,
      String? label,
      String? color,
      String? gender,
      String? brand,
      String? title,
      String? productName,
      String? sellerName,
      String? link,
      String? image,
      String? sourceImage,
      List<Point>? points});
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
    Object? savedAt = freezed,
    Object? createdAtScan = freezed,
    Object? label = freezed,
    Object? color = freezed,
    Object? gender = freezed,
    Object? brand = freezed,
    Object? title = freezed,
    Object? productName = freezed,
    Object? sellerName = freezed,
    Object? link = freezed,
    Object? image = freezed,
    Object? sourceImage = freezed,
    Object? points = freezed,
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
      savedAt: freezed == savedAt
          ? _self.savedAt
          : savedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAtScan: freezed == createdAtScan
          ? _self.createdAtScan
          : createdAtScan // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      label: freezed == label
          ? _self.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      brand: freezed == brand
          ? _self.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _self.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      sellerName: freezed == sellerName
          ? _self.sellerName
          : sellerName // ignore: cast_nullable_to_non_nullable
              as String?,
      link: freezed == link
          ? _self.link
          : link // ignore: cast_nullable_to_non_nullable
              as String?,
      image: freezed == image
          ? _self.image
          : image // ignore: cast_nullable_to_non_nullable
              as String?,
      sourceImage: freezed == sourceImage
          ? _self.sourceImage
          : sourceImage // ignore: cast_nullable_to_non_nullable
              as String?,
      points: freezed == points
          ? _self.points
          : points // ignore: cast_nullable_to_non_nullable
              as List<Point>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Item implements Item {
  _Item(
      {this.id,
      this.scanId,
      this.clothingId,
      this.savedAt,
      this.createdAtScan,
      this.label,
      this.color,
      this.gender,
      this.brand,
      this.title,
      this.productName,
      this.sellerName,
      this.link,
      this.image,
      this.sourceImage,
      final List<Point>? points})
      : _points = points;
  factory _Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);

  @override
  final String? id;
  @override
  final String? scanId;
  @override
  final String? clothingId;
  @override
  final DateTime? savedAt;
  @override
  final DateTime? createdAtScan;
  @override
  final String? label;
  @override
  final String? color;
  @override
  final String? gender;
  @override
  final String? brand;
  @override
  final String? title;
  @override
  final String? productName;
  @override
  final String? sellerName;
  @override
  final String? link;
  @override
  final String? image;
  @override
  final String? sourceImage;
  final List<Point>? _points;
  @override
  List<Point>? get points {
    final value = _points;
    if (value == null) return null;
    if (_points is EqualUnmodifiableListView) return _points;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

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
            (identical(other.savedAt, savedAt) || other.savedAt == savedAt) &&
            (identical(other.createdAtScan, createdAtScan) ||
                other.createdAtScan == createdAtScan) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.sellerName, sellerName) ||
                other.sellerName == sellerName) &&
            (identical(other.link, link) || other.link == link) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.sourceImage, sourceImage) ||
                other.sourceImage == sourceImage) &&
            const DeepCollectionEquality().equals(other._points, _points));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      scanId,
      clothingId,
      savedAt,
      createdAtScan,
      label,
      color,
      gender,
      brand,
      title,
      productName,
      sellerName,
      link,
      image,
      sourceImage,
      const DeepCollectionEquality().hash(_points));

  @override
  String toString() {
    return 'Item(id: $id, scanId: $scanId, clothingId: $clothingId, savedAt: $savedAt, createdAtScan: $createdAtScan, label: $label, color: $color, gender: $gender, brand: $brand, title: $title, productName: $productName, sellerName: $sellerName, link: $link, image: $image, sourceImage: $sourceImage, points: $points)';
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
      DateTime? savedAt,
      DateTime? createdAtScan,
      String? label,
      String? color,
      String? gender,
      String? brand,
      String? title,
      String? productName,
      String? sellerName,
      String? link,
      String? image,
      String? sourceImage,
      List<Point>? points});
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
    Object? savedAt = freezed,
    Object? createdAtScan = freezed,
    Object? label = freezed,
    Object? color = freezed,
    Object? gender = freezed,
    Object? brand = freezed,
    Object? title = freezed,
    Object? productName = freezed,
    Object? sellerName = freezed,
    Object? link = freezed,
    Object? image = freezed,
    Object? sourceImage = freezed,
    Object? points = freezed,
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
      savedAt: freezed == savedAt
          ? _self.savedAt
          : savedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAtScan: freezed == createdAtScan
          ? _self.createdAtScan
          : createdAtScan // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      label: freezed == label
          ? _self.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      brand: freezed == brand
          ? _self.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _self.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      sellerName: freezed == sellerName
          ? _self.sellerName
          : sellerName // ignore: cast_nullable_to_non_nullable
              as String?,
      link: freezed == link
          ? _self.link
          : link // ignore: cast_nullable_to_non_nullable
              as String?,
      image: freezed == image
          ? _self.image
          : image // ignore: cast_nullable_to_non_nullable
              as String?,
      sourceImage: freezed == sourceImage
          ? _self.sourceImage
          : sourceImage // ignore: cast_nullable_to_non_nullable
              as String?,
      points: freezed == points
          ? _self._points
          : points // ignore: cast_nullable_to_non_nullable
              as List<Point>?,
    ));
  }
}

// dart format on
