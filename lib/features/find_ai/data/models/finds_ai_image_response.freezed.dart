// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'finds_ai_image_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FindsAiImageResponse {
  String? get imageUrl;
  String? get scanId;
  List<Clothe>? get clothes;
  String? get source;

  /// Create a copy of FindsAiImageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FindsAiImageResponseCopyWith<FindsAiImageResponse> get copyWith =>
      _$FindsAiImageResponseCopyWithImpl<FindsAiImageResponse>(
          this as FindsAiImageResponse, _$identity);

  /// Serializes this FindsAiImageResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FindsAiImageResponse &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.scanId, scanId) || other.scanId == scanId) &&
            const DeepCollectionEquality().equals(other.clothes, clothes) &&
            (identical(other.source, source) || other.source == source));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, imageUrl, scanId,
      const DeepCollectionEquality().hash(clothes), source);

  @override
  String toString() {
    return 'FindsAiImageResponse(imageUrl: $imageUrl, scanId: $scanId, clothes: $clothes, source: $source)';
  }
}

/// @nodoc
abstract mixin class $FindsAiImageResponseCopyWith<$Res> {
  factory $FindsAiImageResponseCopyWith(FindsAiImageResponse value,
          $Res Function(FindsAiImageResponse) _then) =
      _$FindsAiImageResponseCopyWithImpl;
  @useResult
  $Res call(
      {String? imageUrl,
      String? scanId,
      List<Clothe>? clothes,
      String? source});
}

/// @nodoc
class _$FindsAiImageResponseCopyWithImpl<$Res>
    implements $FindsAiImageResponseCopyWith<$Res> {
  _$FindsAiImageResponseCopyWithImpl(this._self, this._then);

  final FindsAiImageResponse _self;
  final $Res Function(FindsAiImageResponse) _then;

  /// Create a copy of FindsAiImageResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imageUrl = freezed,
    Object? scanId = freezed,
    Object? clothes = freezed,
    Object? source = freezed,
  }) {
    return _then(_self.copyWith(
      imageUrl: freezed == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      scanId: freezed == scanId
          ? _self.scanId
          : scanId // ignore: cast_nullable_to_non_nullable
              as String?,
      clothes: freezed == clothes
          ? _self.clothes
          : clothes // ignore: cast_nullable_to_non_nullable
              as List<Clothe>?,
      source: freezed == source
          ? _self.source
          : source // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _FindsAiImageResponse implements FindsAiImageResponse {
  const _FindsAiImageResponse(
      {this.imageUrl, this.scanId, final List<Clothe>? clothes, this.source})
      : _clothes = clothes;
  factory _FindsAiImageResponse.fromJson(Map<String, dynamic> json) =>
      _$FindsAiImageResponseFromJson(json);

  @override
  final String? imageUrl;
  @override
  final String? scanId;
  final List<Clothe>? _clothes;
  @override
  List<Clothe>? get clothes {
    final value = _clothes;
    if (value == null) return null;
    if (_clothes is EqualUnmodifiableListView) return _clothes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? source;

  /// Create a copy of FindsAiImageResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FindsAiImageResponseCopyWith<_FindsAiImageResponse> get copyWith =>
      __$FindsAiImageResponseCopyWithImpl<_FindsAiImageResponse>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$FindsAiImageResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FindsAiImageResponse &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.scanId, scanId) || other.scanId == scanId) &&
            const DeepCollectionEquality().equals(other._clothes, _clothes) &&
            (identical(other.source, source) || other.source == source));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, imageUrl, scanId,
      const DeepCollectionEquality().hash(_clothes), source);

  @override
  String toString() {
    return 'FindsAiImageResponse(imageUrl: $imageUrl, scanId: $scanId, clothes: $clothes, source: $source)';
  }
}

/// @nodoc
abstract mixin class _$FindsAiImageResponseCopyWith<$Res>
    implements $FindsAiImageResponseCopyWith<$Res> {
  factory _$FindsAiImageResponseCopyWith(_FindsAiImageResponse value,
          $Res Function(_FindsAiImageResponse) _then) =
      __$FindsAiImageResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? imageUrl,
      String? scanId,
      List<Clothe>? clothes,
      String? source});
}

/// @nodoc
class __$FindsAiImageResponseCopyWithImpl<$Res>
    implements _$FindsAiImageResponseCopyWith<$Res> {
  __$FindsAiImageResponseCopyWithImpl(this._self, this._then);

  final _FindsAiImageResponse _self;
  final $Res Function(_FindsAiImageResponse) _then;

  /// Create a copy of FindsAiImageResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? imageUrl = freezed,
    Object? scanId = freezed,
    Object? clothes = freezed,
    Object? source = freezed,
  }) {
    return _then(_FindsAiImageResponse(
      imageUrl: freezed == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      scanId: freezed == scanId
          ? _self.scanId
          : scanId // ignore: cast_nullable_to_non_nullable
              as String?,
      clothes: freezed == clothes
          ? _self._clothes
          : clothes // ignore: cast_nullable_to_non_nullable
              as List<Clothe>?,
      source: freezed == source
          ? _self.source
          : source // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$Clothe {
  String? get label;
  List<Point>? get points;
  Point? get labelPosition; // Precise label position from SAM mask
  List<Product>? get products;
  String? get color;
  List<String>? get colors;
  String? get gender;
  String? get id;

  /// Create a copy of Clothe
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClotheCopyWith<Clothe> get copyWith =>
      _$ClotheCopyWithImpl<Clothe>(this as Clothe, _$identity);

  /// Serializes this Clothe to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Clothe &&
            (identical(other.label, label) || other.label == label) &&
            const DeepCollectionEquality().equals(other.points, points) &&
            (identical(other.labelPosition, labelPosition) ||
                other.labelPosition == labelPosition) &&
            const DeepCollectionEquality().equals(other.products, products) &&
            (identical(other.color, color) || other.color == color) &&
            const DeepCollectionEquality().equals(other.colors, colors) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      label,
      const DeepCollectionEquality().hash(points),
      labelPosition,
      const DeepCollectionEquality().hash(products),
      color,
      const DeepCollectionEquality().hash(colors),
      gender,
      id);

  @override
  String toString() {
    return 'Clothe(label: $label, points: $points, labelPosition: $labelPosition, products: $products, color: $color, colors: $colors, gender: $gender, id: $id)';
  }
}

/// @nodoc
abstract mixin class $ClotheCopyWith<$Res> {
  factory $ClotheCopyWith(Clothe value, $Res Function(Clothe) _then) =
      _$ClotheCopyWithImpl;
  @useResult
  $Res call(
      {String? label,
      List<Point>? points,
      Point? labelPosition,
      List<Product>? products,
      String? color,
      List<String>? colors,
      String? gender,
      String? id});

  $PointCopyWith<$Res>? get labelPosition;
}

/// @nodoc
class _$ClotheCopyWithImpl<$Res> implements $ClotheCopyWith<$Res> {
  _$ClotheCopyWithImpl(this._self, this._then);

  final Clothe _self;
  final $Res Function(Clothe) _then;

  /// Create a copy of Clothe
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = freezed,
    Object? points = freezed,
    Object? labelPosition = freezed,
    Object? products = freezed,
    Object? color = freezed,
    Object? colors = freezed,
    Object? gender = freezed,
    Object? id = freezed,
  }) {
    return _then(_self.copyWith(
      label: freezed == label
          ? _self.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
      points: freezed == points
          ? _self.points
          : points // ignore: cast_nullable_to_non_nullable
              as List<Point>?,
      labelPosition: freezed == labelPosition
          ? _self.labelPosition
          : labelPosition // ignore: cast_nullable_to_non_nullable
              as Point?,
      products: freezed == products
          ? _self.products
          : products // ignore: cast_nullable_to_non_nullable
              as List<Product>?,
      color: freezed == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      colors: freezed == colors
          ? _self.colors
          : colors // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      gender: freezed == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of Clothe
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PointCopyWith<$Res>? get labelPosition {
    if (_self.labelPosition == null) {
      return null;
    }

    return $PointCopyWith<$Res>(_self.labelPosition!, (value) {
      return _then(_self.copyWith(labelPosition: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _Clothe implements Clothe {
  const _Clothe(
      {this.label,
      final List<Point>? points,
      this.labelPosition,
      final List<Product>? products,
      this.color,
      final List<String>? colors,
      this.gender,
      this.id})
      : _points = points,
        _products = products,
        _colors = colors;
  factory _Clothe.fromJson(Map<String, dynamic> json) => _$ClotheFromJson(json);

  @override
  final String? label;
  final List<Point>? _points;
  @override
  List<Point>? get points {
    final value = _points;
    if (value == null) return null;
    if (_points is EqualUnmodifiableListView) return _points;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final Point? labelPosition;
// Precise label position from SAM mask
  final List<Product>? _products;
// Precise label position from SAM mask
  @override
  List<Product>? get products {
    final value = _products;
    if (value == null) return null;
    if (_products is EqualUnmodifiableListView) return _products;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? color;
  final List<String>? _colors;
  @override
  List<String>? get colors {
    final value = _colors;
    if (value == null) return null;
    if (_colors is EqualUnmodifiableListView) return _colors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? gender;
  @override
  final String? id;

  /// Create a copy of Clothe
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClotheCopyWith<_Clothe> get copyWith =>
      __$ClotheCopyWithImpl<_Clothe>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ClotheToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Clothe &&
            (identical(other.label, label) || other.label == label) &&
            const DeepCollectionEquality().equals(other._points, _points) &&
            (identical(other.labelPosition, labelPosition) ||
                other.labelPosition == labelPosition) &&
            const DeepCollectionEquality().equals(other._products, _products) &&
            (identical(other.color, color) || other.color == color) &&
            const DeepCollectionEquality().equals(other._colors, _colors) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      label,
      const DeepCollectionEquality().hash(_points),
      labelPosition,
      const DeepCollectionEquality().hash(_products),
      color,
      const DeepCollectionEquality().hash(_colors),
      gender,
      id);

  @override
  String toString() {
    return 'Clothe(label: $label, points: $points, labelPosition: $labelPosition, products: $products, color: $color, colors: $colors, gender: $gender, id: $id)';
  }
}

/// @nodoc
abstract mixin class _$ClotheCopyWith<$Res> implements $ClotheCopyWith<$Res> {
  factory _$ClotheCopyWith(_Clothe value, $Res Function(_Clothe) _then) =
      __$ClotheCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? label,
      List<Point>? points,
      Point? labelPosition,
      List<Product>? products,
      String? color,
      List<String>? colors,
      String? gender,
      String? id});

  @override
  $PointCopyWith<$Res>? get labelPosition;
}

/// @nodoc
class __$ClotheCopyWithImpl<$Res> implements _$ClotheCopyWith<$Res> {
  __$ClotheCopyWithImpl(this._self, this._then);

  final _Clothe _self;
  final $Res Function(_Clothe) _then;

  /// Create a copy of Clothe
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? label = freezed,
    Object? points = freezed,
    Object? labelPosition = freezed,
    Object? products = freezed,
    Object? color = freezed,
    Object? colors = freezed,
    Object? gender = freezed,
    Object? id = freezed,
  }) {
    return _then(_Clothe(
      label: freezed == label
          ? _self.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
      points: freezed == points
          ? _self._points
          : points // ignore: cast_nullable_to_non_nullable
              as List<Point>?,
      labelPosition: freezed == labelPosition
          ? _self.labelPosition
          : labelPosition // ignore: cast_nullable_to_non_nullable
              as Point?,
      products: freezed == products
          ? _self._products
          : products // ignore: cast_nullable_to_non_nullable
              as List<Product>?,
      color: freezed == color
          ? _self.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      colors: freezed == colors
          ? _self._colors
          : colors // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      gender: freezed == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of Clothe
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PointCopyWith<$Res>? get labelPosition {
    if (_self.labelPosition == null) {
      return null;
    }

    return $PointCopyWith<$Res>(_self.labelPosition!, (value) {
      return _then(_self.copyWith(labelPosition: value));
    });
  }
}

/// @nodoc
mixin _$Point {
  double? get x;
  double? get y;
  String? get id;

  /// Create a copy of Point
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PointCopyWith<Point> get copyWith =>
      _$PointCopyWithImpl<Point>(this as Point, _$identity);

  /// Serializes this Point to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Point &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, x, y, id);

  @override
  String toString() {
    return 'Point(x: $x, y: $y, id: $id)';
  }
}

/// @nodoc
abstract mixin class $PointCopyWith<$Res> {
  factory $PointCopyWith(Point value, $Res Function(Point) _then) =
      _$PointCopyWithImpl;
  @useResult
  $Res call({double? x, double? y, String? id});
}

/// @nodoc
class _$PointCopyWithImpl<$Res> implements $PointCopyWith<$Res> {
  _$PointCopyWithImpl(this._self, this._then);

  final Point _self;
  final $Res Function(Point) _then;

  /// Create a copy of Point
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? x = freezed,
    Object? y = freezed,
    Object? id = freezed,
  }) {
    return _then(_self.copyWith(
      x: freezed == x
          ? _self.x
          : x // ignore: cast_nullable_to_non_nullable
              as double?,
      y: freezed == y
          ? _self.y
          : y // ignore: cast_nullable_to_non_nullable
              as double?,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Point implements Point {
  const _Point({this.x, this.y, this.id});
  factory _Point.fromJson(Map<String, dynamic> json) => _$PointFromJson(json);

  @override
  final double? x;
  @override
  final double? y;
  @override
  final String? id;

  /// Create a copy of Point
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PointCopyWith<_Point> get copyWith =>
      __$PointCopyWithImpl<_Point>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PointToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Point &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, x, y, id);

  @override
  String toString() {
    return 'Point(x: $x, y: $y, id: $id)';
  }
}

/// @nodoc
abstract mixin class _$PointCopyWith<$Res> implements $PointCopyWith<$Res> {
  factory _$PointCopyWith(_Point value, $Res Function(_Point) _then) =
      __$PointCopyWithImpl;
  @override
  @useResult
  $Res call({double? x, double? y, String? id});
}

/// @nodoc
class __$PointCopyWithImpl<$Res> implements _$PointCopyWith<$Res> {
  __$PointCopyWithImpl(this._self, this._then);

  final _Point _self;
  final $Res Function(_Point) _then;

  /// Create a copy of Point
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? x = freezed,
    Object? y = freezed,
    Object? id = freezed,
  }) {
    return _then(_Point(
      x: freezed == x
          ? _self.x
          : x // ignore: cast_nullable_to_non_nullable
              as double?,
      y: freezed == y
          ? _self.y
          : y // ignore: cast_nullable_to_non_nullable
              as double?,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$Product {
  String? get link;
  String? get imageLink;
  String? get productName;
  String? get description;
  String? get sellerName;
  String? get id;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProductCopyWith<Product> get copyWith =>
      _$ProductCopyWithImpl<Product>(this as Product, _$identity);

  /// Serializes this Product to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Product &&
            (identical(other.link, link) || other.link == link) &&
            (identical(other.imageLink, imageLink) ||
                other.imageLink == imageLink) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.sellerName, sellerName) ||
                other.sellerName == sellerName) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, link, imageLink, productName, description, sellerName, id);

  @override
  String toString() {
    return 'Product(link: $link, imageLink: $imageLink, productName: $productName, description: $description, sellerName: $sellerName, id: $id)';
  }
}

/// @nodoc
abstract mixin class $ProductCopyWith<$Res> {
  factory $ProductCopyWith(Product value, $Res Function(Product) _then) =
      _$ProductCopyWithImpl;
  @useResult
  $Res call(
      {String? link,
      String? imageLink,
      String? productName,
      String? description,
      String? sellerName,
      String? id});
}

/// @nodoc
class _$ProductCopyWithImpl<$Res> implements $ProductCopyWith<$Res> {
  _$ProductCopyWithImpl(this._self, this._then);

  final Product _self;
  final $Res Function(Product) _then;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? link = freezed,
    Object? imageLink = freezed,
    Object? productName = freezed,
    Object? description = freezed,
    Object? sellerName = freezed,
    Object? id = freezed,
  }) {
    return _then(_self.copyWith(
      link: freezed == link
          ? _self.link
          : link // ignore: cast_nullable_to_non_nullable
              as String?,
      imageLink: freezed == imageLink
          ? _self.imageLink
          : imageLink // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _self.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      sellerName: freezed == sellerName
          ? _self.sellerName
          : sellerName // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Product implements Product {
  const _Product(
      {this.link,
      this.imageLink,
      this.productName,
      this.description,
      this.sellerName,
      this.id});
  factory _Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  @override
  final String? link;
  @override
  final String? imageLink;
  @override
  final String? productName;
  @override
  final String? description;
  @override
  final String? sellerName;
  @override
  final String? id;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProductCopyWith<_Product> get copyWith =>
      __$ProductCopyWithImpl<_Product>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ProductToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Product &&
            (identical(other.link, link) || other.link == link) &&
            (identical(other.imageLink, imageLink) ||
                other.imageLink == imageLink) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.sellerName, sellerName) ||
                other.sellerName == sellerName) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, link, imageLink, productName, description, sellerName, id);

  @override
  String toString() {
    return 'Product(link: $link, imageLink: $imageLink, productName: $productName, description: $description, sellerName: $sellerName, id: $id)';
  }
}

/// @nodoc
abstract mixin class _$ProductCopyWith<$Res> implements $ProductCopyWith<$Res> {
  factory _$ProductCopyWith(_Product value, $Res Function(_Product) _then) =
      __$ProductCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? link,
      String? imageLink,
      String? productName,
      String? description,
      String? sellerName,
      String? id});
}

/// @nodoc
class __$ProductCopyWithImpl<$Res> implements _$ProductCopyWith<$Res> {
  __$ProductCopyWithImpl(this._self, this._then);

  final _Product _self;
  final $Res Function(_Product) _then;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? link = freezed,
    Object? imageLink = freezed,
    Object? productName = freezed,
    Object? description = freezed,
    Object? sellerName = freezed,
    Object? id = freezed,
  }) {
    return _then(_Product(
      link: freezed == link
          ? _self.link
          : link // ignore: cast_nullable_to_non_nullable
              as String?,
      imageLink: freezed == imageLink
          ? _self.imageLink
          : imageLink // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _self.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      sellerName: freezed == sellerName
          ? _self.sellerName
          : sellerName // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
