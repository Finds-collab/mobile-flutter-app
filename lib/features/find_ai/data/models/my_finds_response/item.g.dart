// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Item _$ItemFromJson(Map<String, dynamic> json) => _Item(
      id: json['id'] as String?,
      scanId: json['scanId'] as String?,
      clothingId: json['clothingId'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      label: json['label'] as String?,
      color: json['color'] as String?,
      gender: json['gender'] as String?,
      productName: json['productName'] as String?,
      sellerName: json['sellerName'] as String?,
      link: json['link'] as String?,
      image: json['image'] as String?,
      sourceImage: json['sourceImage'] as String?,
      points: (json['points'] as List<dynamic>?)
          ?.map((e) => Point.fromJson(e as Map<String, dynamic>))
          .toList(),
      confidence: (json['confidence'] as num?)?.toDouble(),
      brand: json['brand'] as String?,
    );

Map<String, dynamic> _$ItemToJson(_Item instance) => <String, dynamic>{
      'id': instance.id,
      'scanId': instance.scanId,
      'clothingId': instance.clothingId,
      'createdAt': instance.createdAt?.toIso8601String(),
      'label': instance.label,
      'color': instance.color,
      'gender': instance.gender,
      'productName': instance.productName,
      'sellerName': instance.sellerName,
      'link': instance.link,
      'image': instance.image,
      'sourceImage': instance.sourceImage,
      'points': instance.points,
      'confidence': instance.confidence,
      'brand': instance.brand,
    };
