// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'blogs_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BlogsState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is BlogsState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BlogsState()';
  }
}

/// @nodoc
class $BlogsStateCopyWith<$Res> {
  $BlogsStateCopyWith(BlogsState _, $Res Function(BlogsState) __);
}

/// @nodoc

class Initial implements BlogsState {
  const Initial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Initial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BlogsState.initial()';
  }
}

/// @nodoc

class Loading implements BlogsState {
  const Loading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Loading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'BlogsState.loading()';
  }
}

/// @nodoc

class Data implements BlogsState {
  const Data({required this.blogPostsResponse});

  final BlogPostsResponse blogPostsResponse;

  /// Create a copy of BlogsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DataCopyWith<Data> get copyWith =>
      _$DataCopyWithImpl<Data>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Data &&
            (identical(other.blogPostsResponse, blogPostsResponse) ||
                other.blogPostsResponse == blogPostsResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, blogPostsResponse);

  @override
  String toString() {
    return 'BlogsState.data(blogPostsResponse: $blogPostsResponse)';
  }
}

/// @nodoc
abstract mixin class $DataCopyWith<$Res> implements $BlogsStateCopyWith<$Res> {
  factory $DataCopyWith(Data value, $Res Function(Data) _then) =
      _$DataCopyWithImpl;
  @useResult
  $Res call({BlogPostsResponse blogPostsResponse});

  $BlogPostsResponseCopyWith<$Res> get blogPostsResponse;
}

/// @nodoc
class _$DataCopyWithImpl<$Res> implements $DataCopyWith<$Res> {
  _$DataCopyWithImpl(this._self, this._then);

  final Data _self;
  final $Res Function(Data) _then;

  /// Create a copy of BlogsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? blogPostsResponse = null,
  }) {
    return _then(Data(
      blogPostsResponse: null == blogPostsResponse
          ? _self.blogPostsResponse
          : blogPostsResponse // ignore: cast_nullable_to_non_nullable
              as BlogPostsResponse,
    ));
  }

  /// Create a copy of BlogsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BlogPostsResponseCopyWith<$Res> get blogPostsResponse {
    return $BlogPostsResponseCopyWith<$Res>(_self.blogPostsResponse, (value) {
      return _then(_self.copyWith(blogPostsResponse: value));
    });
  }
}

/// @nodoc

class BlogContent implements BlogsState {
  const BlogContent({required this.blogContentResponse});

  final BlogContentResponse blogContentResponse;

  /// Create a copy of BlogsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BlogContentCopyWith<BlogContent> get copyWith =>
      _$BlogContentCopyWithImpl<BlogContent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BlogContent &&
            (identical(other.blogContentResponse, blogContentResponse) ||
                other.blogContentResponse == blogContentResponse));
  }

  @override
  int get hashCode => Object.hash(runtimeType, blogContentResponse);

  @override
  String toString() {
    return 'BlogsState.content(blogContentResponse: $blogContentResponse)';
  }
}

/// @nodoc
abstract mixin class $BlogContentCopyWith<$Res>
    implements $BlogsStateCopyWith<$Res> {
  factory $BlogContentCopyWith(
          BlogContent value, $Res Function(BlogContent) _then) =
      _$BlogContentCopyWithImpl;
  @useResult
  $Res call({BlogContentResponse blogContentResponse});

  $BlogContentResponseCopyWith<$Res> get blogContentResponse;
}

/// @nodoc
class _$BlogContentCopyWithImpl<$Res> implements $BlogContentCopyWith<$Res> {
  _$BlogContentCopyWithImpl(this._self, this._then);

  final BlogContent _self;
  final $Res Function(BlogContent) _then;

  /// Create a copy of BlogsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? blogContentResponse = null,
  }) {
    return _then(BlogContent(
      blogContentResponse: null == blogContentResponse
          ? _self.blogContentResponse
          : blogContentResponse // ignore: cast_nullable_to_non_nullable
              as BlogContentResponse,
    ));
  }

  /// Create a copy of BlogsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BlogContentResponseCopyWith<$Res> get blogContentResponse {
    return $BlogContentResponseCopyWith<$Res>(_self.blogContentResponse,
        (value) {
      return _then(_self.copyWith(blogContentResponse: value));
    });
  }
}

/// @nodoc

class Error implements BlogsState {
  const Error(this.error);

  final String error;

  /// Create a copy of BlogsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ErrorCopyWith<Error> get copyWith =>
      _$ErrorCopyWithImpl<Error>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Error &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  @override
  String toString() {
    return 'BlogsState.error(error: $error)';
  }
}

/// @nodoc
abstract mixin class $ErrorCopyWith<$Res> implements $BlogsStateCopyWith<$Res> {
  factory $ErrorCopyWith(Error value, $Res Function(Error) _then) =
      _$ErrorCopyWithImpl;
  @useResult
  $Res call({String error});
}

/// @nodoc
class _$ErrorCopyWithImpl<$Res> implements $ErrorCopyWith<$Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error _self;
  final $Res Function(Error) _then;

  /// Create a copy of BlogsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = null,
  }) {
    return _then(Error(
      null == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
