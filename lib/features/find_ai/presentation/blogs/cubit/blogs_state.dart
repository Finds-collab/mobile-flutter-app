part of 'blogs_cubit.dart';

@freezed
sealed class BlogsState with _$BlogsState {
  const factory BlogsState.initial() = Initial;
  const factory BlogsState.loading() = Loading;
  const factory BlogsState.data({
    required BlogPostsResponse blogPostsResponse,
  }) = Data;
  const factory BlogsState.content({
    required BlogContentResponse blogContentResponse,
  }) = BlogContent;
  const factory BlogsState.error(String error) = Error;
}
