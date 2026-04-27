// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Item _$ItemFromJson(Map<String, dynamic> json) => _Item(
      id: json['id'] as String?,
      scanId: json['scanId'] as String?,
      clothingId: json['clothingId'] as String?,
      savedAt: json['savedAt'] == null
          ? null
          : DateTime.parse(json['savedAt'] as String),
      createdAtScan: json['createdAtScan'] == null
          ? null
          : DateTime.parse(json['createdAtScan'] as String),
      label: json['label'] as String?,
      color: json['color'] as String?,
      gender: json['gender'] as String?,
      brand: json['brand'] as String?,
      title: json['title'] as String?,
      productName: json['productName'] as String?,
      sellerName: json['sellerName'] as String?,
      link: json['link'] as String?,
      image: json['image'] as String?,
      sourceImage: json['sourceImage'] as String?,
      points: (json['points'] as List<dynamic>?)
          ?.map((e) => Point.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ItemToJson(_Item instance) => <String, dynamic>{
      'id': instance.id,
      'scanId': instance.scanId,
      'clothingId': instance.clothingId,
      'savedAt': instance.savedAt?.toIso8601String(),
      'createdAtScan': instance.createdAtScan?.toIso8601String(),
      'label': instance.label,
      'color': instance.color,
      'gender': instance.gender,
      'brand': instance.brand,
      'title': instance.title,
      'productName': instance.productName,
      'sellerName': instance.sellerName,
      'link': instance.link,
      'image': instance.image,
      'sourceImage': instance.sourceImage,
      'points': instance.points,
    };
