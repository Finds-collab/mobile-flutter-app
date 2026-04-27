// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trending_feed_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrendingFeedResponse _$TrendingFeedResponseFromJson(
        Map<String, dynamic> json) =>
    _TrendingFeedResponse(
      range: json['range'] == null
          ? null
          : Range.fromJson(json['range'] as Map<String, dynamic>),
      compareTo: json['compareTo'] == null
          ? null
          : CompareTo.fromJson(json['compareTo'] as Map<String, dynamic>),
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => Item.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TrendingFeedResponseToJson(
        _TrendingFeedResponse instance) =>
    <String, dynamic>{
      'range': instance.range,
      'compareTo': instance.compareTo,
      'items': instance.items,
    };
