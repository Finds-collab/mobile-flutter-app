// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trend.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Trend _$TrendFromJson(Map<String, dynamic> json) => _Trend(
      count: (json['count'] as num?)?.toInt(),
      growthPct: (json['growthPct'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TrendToJson(_Trend instance) => <String, dynamic>{
      'count': instance.count,
      'growthPct': instance.growthPct,
    };
