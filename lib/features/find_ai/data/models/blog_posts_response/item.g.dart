// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Item _$ItemFromJson(Map<String, dynamic> json) => _Item(
      id: json['id'] as String?,
      slug: json['slug'] as String?,
      title: json['title'] as String?,
      coverImageUrl: json['coverImageUrl'] as String?,
      category: json['category'] as String?,
      isSponsored: json['isSponsored'] as bool?,
      date:
          json['date'] == null ? null : DateTime.parse(json['date'] as String),
      likes: (json['likes'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ItemToJson(_Item instance) => <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'title': instance.title,
      'coverImageUrl': instance.coverImageUrl,
      'category': instance.category,
      'isSponsored': instance.isSponsored,
      'date': instance.date?.toIso8601String(),
      'likes': instance.likes,
    };
