// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Stats _$StatsFromJson(Map<String, dynamic> json) => _Stats(
      views: (json['views'] as num?)?.toInt(),
      likes: (json['likes'] as num?)?.toInt(),
    );

Map<String, dynamic> _$StatsToJson(_Stats instance) => <String, dynamic>{
      'views': instance.views,
      'likes': instance.likes,
    };
