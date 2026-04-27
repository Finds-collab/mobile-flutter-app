// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blog_posts_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BlogPostsResponse _$BlogPostsResponseFromJson(Map<String, dynamic> json) =>
    _BlogPostsResponse(
      page: (json['page'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
      hasPrev: json['hasPrev'] as bool?,
      hasNext: json['hasNext'] as bool?,
      prevPage: json['prevPage'],
      nextPage: json['nextPage'],
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => Item.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BlogPostsResponseToJson(_BlogPostsResponse instance) =>
    <String, dynamic>{
      'page': instance.page,
      'limit': instance.limit,
      'total': instance.total,
      'totalPages': instance.totalPages,
      'hasPrev': instance.hasPrev,
      'hasNext': instance.hasNext,
      'prevPage': instance.prevPage,
      'nextPage': instance.nextPage,
      'items': instance.items,
    };
