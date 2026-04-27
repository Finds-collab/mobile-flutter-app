// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stylists_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StylistsResponse _$StylistsResponseFromJson(Map<String, dynamic> json) =>
    _StylistsResponse(
      success: json['success'] as bool?,
      page: (json['page'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => Item.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StylistsResponseToJson(_StylistsResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'page': instance.page,
      'limit': instance.limit,
      'total': instance.total,
      'items': instance.items,
    };
