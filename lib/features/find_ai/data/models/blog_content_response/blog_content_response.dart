import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_boilerplate/features/find_ai/data/models/blog_content_response/stats.dart';

part 'blog_content_response.freezed.dart';
part 'blog_content_response.g.dart';

@freezed
sealed class BlogContentResponse with _$BlogContentResponse {
  factory BlogContentResponse({
    String? id,
    String? slug,
    String? title,
    String? coverImageUrl,
    String? category,
    bool? isSponsored,
    DateTime? publishedAt,
    Stats? stats,
    String? bodyHtml,
    String? createdBy,
  }) = _BlogContentResponse;

  factory BlogContentResponse.fromJson(Map<String, dynamic> json) =>
      _$BlogContentResponseFromJson(json);
}
