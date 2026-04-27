// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Item _$ItemFromJson(Map<String, dynamic> json) => _Item(
      id: json['id'] as String?,
      scanId: json['scanId'] as String?,
      clothingId: json['clothingId'] as String?,
      image: json['image'] as String?,
      title: json['title'] as String?,
      brand: json['brand'] as String?,
      href: json['href'] as String?,
      cta: json['cta'] as String?,
      tag: json['tag'] as String?,
      sponsored: json['sponsored'] as bool?,
      trend: json['trend'] == null
          ? null
          : Trend.fromJson(json['trend'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ItemToJson(_Item instance) => <String, dynamic>{
      'id': instance.id,
      'scanId': instance.scanId,
      'clothingId': instance.clothingId,
      'image': instance.image,
      'title': instance.title,
      'brand': instance.brand,
      'href': instance.href,
      'cta': instance.cta,
      'tag': instance.tag,
      'sponsored': instance.sponsored,
      'trend': instance.trend,
    };
