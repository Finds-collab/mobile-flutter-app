// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blog_content_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BlogContentResponse _$BlogContentResponseFromJson(Map<String, dynamic> json) =>
    _BlogContentResponse(
      id: json['id'] as String?,
      slug: json['slug'] as String?,
      title: json['title'] as String?,
      coverImageUrl: json['coverImageUrl'] as String?,
      category: json['category'] as String?,
      isSponsored: json['isSponsored'] as bool?,
      publishedAt: json['publishedAt'] == null
          ? null
          : DateTime.parse(json['publishedAt'] as String),
      stats: json['stats'] == null
          ? null
          : Stats.fromJson(json['stats'] as Map<String, dynamic>),
      bodyHtml: json['bodyHtml'] as String?,
      createdBy: json['createdBy'] as String?,
    );

Map<String, dynamic> _$BlogContentResponseToJson(
        _BlogContentResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'title': instance.title,
      'coverImageUrl': instance.coverImageUrl,
      'category': instance.category,
      'isSponsored': instance.isSponsored,
      'publishedAt': instance.publishedAt?.toIso8601String(),
      'stats': instance.stats,
      'bodyHtml': instance.bodyHtml,
      'createdBy': instance.createdBy,
    };
