// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_items_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SavedItemsResponse _$SavedItemsResponseFromJson(Map<String, dynamic> json) =>
    _SavedItemsResponse(
      success: json['success'] as bool?,
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => Item.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SavedItemsResponseToJson(_SavedItemsResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'items': instance.items,
    };
