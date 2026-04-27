// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'blog_posts_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BlogPostsResponse {
  int? get page;
  int? get limit;
  int? get total;
  int? get totalPages;
  bool? get hasPrev;
  bool? get hasNext;
  dynamic get prevPage;
  dynamic get nextPage;
  List<Item>? get items;

  /// Create a copy of BlogPostsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BlogPostsResponseCopyWith<BlogPostsResponse> get copyWith =>
      _$BlogPostsResponseCopyWithImpl<BlogPostsResponse>(
          this as BlogPostsResponse, _$identity);

  /// Serializes this BlogPostsResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BlogPostsResponse &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages) &&
            (identical(other.hasPrev, hasPrev) || other.hasPrev == hasPrev) &&
            (identical(other.hasNext, hasNext) || other.hasNext == hasNext) &&
            const DeepCollectionEquality().equals(other.prevPage, prevPage) &&
            const DeepCollectionEquality().equals(other.nextPage, nextPage) &&
            const DeepCollectionEquality().equals(other.items, items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      page,
      limit,
      total,
      totalPages,
      hasPrev,
      hasNext,
      const DeepCollectionEquality().hash(prevPage),
      const DeepCollectionEquality().hash(nextPage),
      const DeepCollectionEquality().hash(items));

  @override
  String toString() {
    return 'BlogPostsResponse(page: $page, limit: $limit, total: $total, totalPages: $totalPages, hasPrev: $hasPrev, hasNext: $hasNext, prevPage: $prevPage, nextPage: $nextPage, items: $items)';
  }
}

/// @nodoc
abstract mixin class $BlogPostsResponseCopyWith<$Res> {
  factory $BlogPostsResponseCopyWith(
          BlogPostsResponse value, $Res Function(BlogPostsResponse) _then) =
      _$BlogPostsResponseCopyWithImpl;
  @useResult
  $Res call(
      {int? page,
      int? limit,
      int? total,
      int? totalPages,
      bool? hasPrev,
      bool? hasNext,
      dynamic prevPage,
      dynamic nextPage,
      List<Item>? items});
}

/// @nodoc
class _$BlogPostsResponseCopyWithImpl<$Res>
    implements $BlogPostsResponseCopyWith<$Res> {
  _$BlogPostsResponseCopyWithImpl(this._self, this._then);

  final BlogPostsResponse _self;
  final $Res Function(BlogPostsResponse) _then;

  /// Create a copy of BlogPostsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? limit = freezed,
    Object? total = freezed,
    Object? totalPages = freezed,
    Object? hasPrev = freezed,
    Object? hasNext = freezed,
    Object? prevPage = freezed,
    Object? nextPage = freezed,
    Object? items = freezed,
  }) {
    return _then(_self.copyWith(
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
      totalPages: freezed == totalPages
          ? _self.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int?,
      hasPrev: freezed == hasPrev
          ? _self.hasPrev
          : hasPrev // ignore: cast_nullable_to_non_nullable
              as bool?,
      hasNext: freezed == hasNext
          ? _self.hasNext
          : hasNext // ignore: cast_nullable_to_non_nullable
              as bool?,
      prevPage: freezed == prevPage
          ? _self.prevPage
          : prevPage // ignore: cast_nullable_to_non_nullable
              as dynamic,
      nextPage: freezed == nextPage
          ? _self.nextPage
          : nextPage // ignore: cast_nullable_to_non_nullable
              as dynamic,
      items: freezed == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Item>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _BlogPostsResponse implements BlogPostsResponse {
  _BlogPostsResponse(
      {this.page,
      this.limit,
      this.total,
      this.totalPages,
      this.hasPrev,
      this.hasNext,
      this.prevPage,
      this.nextPage,
      final List<Item>? items})
      : _items = items;
  factory _BlogPostsResponse.fromJson(Map<String, dynamic> json) =>
      _$BlogPostsResponseFromJson(json);

  @override
  final int? page;
  @override
  final int? limit;
  @override
  final int? total;
  @override
  final int? totalPages;
  @override
  final bool? hasPrev;
  @override
  final bool? hasNext;
  @override
  final dynamic prevPage;
  @override
  final dynamic nextPage;
  final List<Item>? _items;
  @override
  List<Item>? get items {
    final value = _items;
    if (value == null) return null;
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of BlogPostsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$BlogPostsResponseCopyWith<_BlogPostsResponse> get copyWith =>
      __$BlogPostsResponseCopyWithImpl<_BlogPostsResponse>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$BlogPostsResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _BlogPostsResponse &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages) &&
            (identical(other.hasPrev, hasPrev) || other.hasPrev == hasPrev) &&
            (identical(other.hasNext, hasNext) || other.hasNext == hasNext) &&
            const DeepCollectionEquality().equals(other.prevPage, prevPage) &&
            const DeepCollectionEquality().equals(other.nextPage, nextPage) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      page,
      limit,
      total,
      totalPages,
      hasPrev,
      hasNext,
      const DeepCollectionEquality().hash(prevPage),
      const DeepCollectionEquality().hash(nextPage),
      const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'BlogPostsResponse(page: $page, limit: $limit, total: $total, totalPages: $totalPages, hasPrev: $hasPrev, hasNext: $hasNext, prevPage: $prevPage, nextPage: $nextPage, items: $items)';
  }
}

/// @nodoc
abstract mixin class _$BlogPostsResponseCopyWith<$Res>
    implements $BlogPostsResponseCopyWith<$Res> {
  factory _$BlogPostsResponseCopyWith(
          _BlogPostsResponse value, $Res Function(_BlogPostsResponse) _then) =
      __$BlogPostsResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int? page,
      int? limit,
      int? total,
      int? totalPages,
      bool? hasPrev,
      bool? hasNext,
      dynamic prevPage,
      dynamic nextPage,
      List<Item>? items});
}

/// @nodoc
class __$BlogPostsResponseCopyWithImpl<$Res>
    implements _$BlogPostsResponseCopyWith<$Res> {
  __$BlogPostsResponseCopyWithImpl(this._self, this._then);

  final _BlogPostsResponse _self;
  final $Res Function(_BlogPostsResponse) _then;

  /// Create a copy of BlogPostsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? page = freezed,
    Object? limit = freezed,
    Object? total = freezed,
    Object? totalPages = freezed,
    Object? hasPrev = freezed,
    Object? hasNext = freezed,
    Object? prevPage = freezed,
    Object? nextPage = freezed,
    Object? items = freezed,
  }) {
    return _then(_BlogPostsResponse(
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
      totalPages: freezed == totalPages
          ? _self.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int?,
      hasPrev: freezed == hasPrev
          ? _self.hasPrev
          : hasPrev // ignore: cast_nullable_to_non_nullable
              as bool?,
      hasNext: freezed == hasNext
          ? _self.hasNext
          : hasNext // ignore: cast_nullable_to_non_nullable
              as bool?,
      prevPage: freezed == prevPage
          ? _self.prevPage
          : prevPage // ignore: cast_nullable_to_non_nullable
              as dynamic,
      nextPage: freezed == nextPage
          ? _self.nextPage
          : nextPage // ignore: cast_nullable_to_non_nullable
              as dynamic,
      items: freezed == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Item>?,
    ));
  }
}

// dart format on
