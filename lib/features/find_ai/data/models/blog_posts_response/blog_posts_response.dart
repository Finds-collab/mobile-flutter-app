import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_boilerplate/features/find_ai/data/models/blog_posts_response/item.dart';

part 'blog_posts_response.freezed.dart';
part 'blog_posts_response.g.dart';

@freezed
sealed class BlogPostsResponse with _$BlogPostsResponse {
  factory BlogPostsResponse({
    int? page,
    int? limit,
    int? total,
    int? totalPages,
    bool? hasPrev,
    bool? hasNext,
    dynamic prevPage,
    dynamic nextPage,
    List<Item>? items,
  }) = _BlogPostsResponse;

  factory BlogPostsResponse.fromJson(Map<String, dynamic> json) =>
      _$BlogPostsResponseFromJson(json);
}
