// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compare_to.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CompareTo _$CompareToFromJson(Map<String, dynamic> json) => _CompareTo(
      start: json['start'] == null
          ? null
          : DateTime.parse(json['start'] as String),
      end: json['end'] == null ? null : DateTime.parse(json['end'] as String),
      days: (json['days'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CompareToToJson(_CompareTo instance) =>
    <String, dynamic>{
      'start': instance.start?.toIso8601String(),
      'end': instance.end?.toIso8601String(),
      'days': instance.days,
    };
