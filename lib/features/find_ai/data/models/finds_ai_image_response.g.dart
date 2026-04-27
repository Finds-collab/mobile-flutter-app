// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'finds_ai_image_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FindsAiImageResponse _$FindsAiImageResponseFromJson(
        Map<String, dynamic> json) =>
    _FindsAiImageResponse(
      imageUrl: json['imageUrl'] as String?,
      scanId: json['scanId'] as String?,
      clothes: (json['clothes'] as List<dynamic>?)
          ?.map((e) => Clothe.fromJson(e as Map<String, dynamic>))
          .toList(),
      source: json['source'] as String?,
    );

Map<String, dynamic> _$FindsAiImageResponseToJson(
        _FindsAiImageResponse instance) =>
    <String, dynamic>{
      'imageUrl': instance.imageUrl,
      'scanId': instance.scanId,
      'clothes': instance.clothes,
      'source': instance.source,
    };

_Clothe _$ClotheFromJson(Map<String, dynamic> json) => _Clothe(
      label: json['label'] as String?,
      points: (json['points'] as List<dynamic>?)
          ?.map((e) => Point.fromJson(e as Map<String, dynamic>))
          .toList(),
      labelPosition: json['labelPosition'] == null
          ? null
          : Point.fromJson(json['labelPosition'] as Map<String, dynamic>),
      products: (json['products'] as List<dynamic>?)
          ?.map((e) => Product.fromJson(e as Map<String, dynamic>))
          .toList(),
      color: json['color'] as String?,
      colors:
          (json['colors'] as List<dynamic>?)?.map((e) => e as String).toList(),
      gender: json['gender'] as String?,
      id: json['id'] as String?,
    );

Map<String, dynamic> _$ClotheToJson(_Clothe instance) => <String, dynamic>{
      'label': instance.label,
      'points': instance.points,
      'labelPosition': instance.labelPosition,
      'products': instance.products,
      'color': instance.color,
      'colors': instance.colors,
      'gender': instance.gender,
      'id': instance.id,
    };

_Point _$PointFromJson(Map<String, dynamic> json) => _Point(
      x: (json['x'] as num?)?.toDouble(),
      y: (json['y'] as num?)?.toDouble(),
      id: json['id'] as String?,
    );

Map<String, dynamic> _$PointToJson(_Point instance) => <String, dynamic>{
      'x': instance.x,
      'y': instance.y,
      'id': instance.id,
    };

_Product _$ProductFromJson(Map<String, dynamic> json) => _Product(
      link: json['link'] as String?,
      imageLink: json['imageLink'] as String?,
      productName: json['productName'] as String?,
      description: json['description'] as String?,
      sellerName: json['sellerName'] as String?,
      id: json['id'] as String?,
    );

Map<String, dynamic> _$ProductToJson(_Product instance) => <String, dynamic>{
      'link': instance.link,
      'imageLink': instance.imageLink,
      'productName': instance.productName,
      'description': instance.description,
      'sellerName': instance.sellerName,
      'id': instance.id,
    };
