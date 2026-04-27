// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'blog_content_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BlogContentResponse {
  String? get id;
  String? get slug;
  String? get title;
  String? get coverImageUrl;
  String? get category;
  bool? get isSponsored;
  DateTime? get publishedAt;
  Stats? get stats;
  String? get bodyHtml;
  String? get createdBy;

  /// Create a copy of BlogContentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BlogContentResponseCopyWith<BlogContentResponse> get copyWith =>
      _$BlogContentResponseCopyWithImpl<BlogContentResponse>(
          this as BlogContentResponse, _$identity);

  /// Serializes this BlogContentResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BlogContentResponse &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.slug, slug) || other.slug == slug) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.coverImageUrl, coverImageUrl) ||
                other.coverImageUrl == coverImageUrl) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.isSponsored, isSponsored) ||
                other.isSponsored == isSponsored) &&
            (identical(other.publishedAt, publishedAt) ||
                other.publishedAt == publishedAt) &&
            (identical(other.stats, stats) || other.stats == stats) &&
            (identical(other.bodyHtml, bodyHtml) ||
                other.bodyHtml == bodyHtml) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, slug, title, coverImageUrl,
      category, isSponsored, publishedAt, stats, bodyHtml, createdBy);

  @override
  String toString() {
    return 'BlogContentResponse(id: $id, slug: $slug, title: $title, coverImageUrl: $coverImageUrl, category: $category, isSponsored: $isSponsored, publishedAt: $publishedAt, stats: $stats, bodyHtml: $bodyHtml, createdBy: $createdBy)';
  }
}

/// @nodoc
abstract mixin class $BlogContentResponseCopyWith<$Res> {
  factory $BlogContentResponseCopyWith(
          BlogContentResponse value, $Res Function(BlogContentResponse) _then) =
      _$BlogContentResponseCopyWithImpl;
  @useResult
  $Res call(
      {String? id,
      String? slug,
      String? title,
      String? coverImageUrl,
      String? category,
      bool? isSponsored,
      DateTime? publishedAt,
      Stats? stats,
      String? bodyHtml,
      String? createdBy});

  $StatsCopyWith<$Res>? get stats;
}

/// @nodoc
class _$BlogContentResponseCopyWithImpl<$Res>
    implements $BlogContentResponseCopyWith<$Res> {
  _$BlogContentResponseCopyWithImpl(this._self, this._then);

  final BlogContentResponse _self;
  final $Res Function(BlogContentResponse) _then;

  /// Create a copy of BlogContentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? slug = freezed,
    Object? title = freezed,
    Object? coverImageUrl = freezed,
    Object? category = freezed,
    Object? isSponsored = freezed,
    Object? publishedAt = freezed,
    Object? stats = freezed,
    Object? bodyHtml = freezed,
    Object? createdBy = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      slug: freezed == slug
          ? _self.slug
          : slug // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      coverImageUrl: freezed == coverImageUrl
          ? _self.coverImageUrl
          : coverImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      category: freezed == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      isSponsored: freezed == isSponsored
          ? _self.isSponsored
          : isSponsored // ignore: cast_nullable_to_non_nullable
              as bool?,
      publishedAt: freezed == publishedAt
          ? _self.publishedAt
          : publishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      stats: freezed == stats
          ? _self.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as Stats?,
      bodyHtml: freezed == bodyHtml
          ? _self.bodyHtml
          : bodyHtml // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of BlogContentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StatsCopyWith<$Res>? get stats {
    if (_self.stats == null) {
      return null;
    }

    return $StatsCopyWith<$Res>(_self.stats!, (value) {
      return _then(_self.copyWith(stats: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _BlogContentResponse implements BlogContentResponse {
  _BlogContentResponse(
      {this.id,
      this.slug,
      this.title,
      this.coverImageUrl,
      this.category,
      this.isSponsored,
      this.publishedAt,
      this.stats,
      this.bodyHtml,
      this.createdBy});
  factory _BlogContentResponse.fromJson(Map<String, dynamic> json) =>
      _$BlogContentResponseFromJson(json);

  @override
  final String? id;
  @override
  final String? slug;
  @override
  final String? title;
  @override
  final String? coverImageUrl;
  @override
  final String? category;
  @override
  final bool? isSponsored;
  @override
  final DateTime? publishedAt;
  @override
  final Stats? stats;
  @override
  final String? bodyHtml;
  @override
  final String? createdBy;

  /// Create a copy of BlogContentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BlogContentResponseCopyWith<_BlogContentResponse> get copyWith =>
      __$BlogContentResponseCopyWithImpl<_BlogContentResponse>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$BlogContentResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BlogContentResponse &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.slug, slug) || other.slug == slug) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.coverImageUrl, coverImageUrl) ||
                other.coverImageUrl == coverImageUrl) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.isSponsored, isSponsored) ||
                other.isSponsored == isSponsored) &&
            (identical(other.publishedAt, publishedAt) ||
                other.publishedAt == publishedAt) &&
            (identical(other.stats, stats) || other.stats == stats) &&
            (identical(other.bodyHtml, bodyHtml) ||
                other.bodyHtml == bodyHtml) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, slug, title, coverImageUrl,
      category, isSponsored, publishedAt, stats, bodyHtml, createdBy);

  @override
  String toString() {
    return 'BlogContentResponse(id: $id, slug: $slug, title: $title, coverImageUrl: $coverImageUrl, category: $category, isSponsored: $isSponsored, publishedAt: $publishedAt, stats: $stats, bodyHtml: $bodyHtml, createdBy: $createdBy)';
  }
}

/// @nodoc
abstract mixin class _$BlogContentResponseCopyWith<$Res>
    implements $BlogContentResponseCopyWith<$Res> {
  factory _$BlogContentResponseCopyWith(_BlogContentResponse value,
          $Res Function(_BlogContentResponse) _then) =
      __$BlogContentResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? id,
      String? slug,
      String? title,
      String? coverImageUrl,
      String? category,
      bool? isSponsored,
      DateTime? publishedAt,
      Stats? stats,
      String? bodyHtml,
      String? createdBy});

  @override
  $StatsCopyWith<$Res>? get stats;
}

/// @nodoc
class __$BlogContentResponseCopyWithImpl<$Res>
    implements _$BlogContentResponseCopyWith<$Res> {
  __$BlogContentResponseCopyWithImpl(this._self, this._then);

  final _BlogContentResponse _self;
  final $Res Function(_BlogContentResponse) _then;

  /// Create a copy of BlogContentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? slug = freezed,
    Object? title = freezed,
    Object? coverImageUrl = freezed,
    Object? category = freezed,
    Object? isSponsored = freezed,
    Object? publishedAt = freezed,
    Object? stats = freezed,
    Object? bodyHtml = freezed,
    Object? createdBy = freezed,
  }) {
    return _then(_BlogContentResponse(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      slug: freezed == slug
          ? _self.slug
          : slug // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      coverImageUrl: freezed == coverImageUrl
          ? _self.coverImageUrl
          : coverImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      category: freezed == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      isSponsored: freezed == isSponsored
          ? _self.isSponsored
          : isSponsored // ignore: cast_nullable_to_non_nullable
              as bool?,
      publishedAt: freezed == publishedAt
          ? _self.publishedAt
          : publishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      stats: freezed == stats
          ? _self.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as Stats?,
      bodyHtml: freezed == bodyHtml
          ? _self.bodyHtml
          : bodyHtml // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of BlogContentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StatsCopyWith<$Res>? get stats {
    if (_self.stats == null) {
      return null;
    }

    return $StatsCopyWith<$Res>(_self.stats!, (value) {
      return _then(_self.copyWith(stats: value));
    });
  }
}

// dart format on
