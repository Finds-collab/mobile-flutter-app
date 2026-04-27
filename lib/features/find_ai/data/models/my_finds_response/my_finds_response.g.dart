// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_finds_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MyFindsResponse _$MyFindsResponseFromJson(Map<String, dynamic> json) =>
    _MyFindsResponse(
      success: json['success'] as bool?,
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => Item.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$MyFindsResponseToJson(_MyFindsResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'items': instance.items,
      'nextCursor': instance.nextCursor,
    };
