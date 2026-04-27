import 'package:freezed_annotation/freezed_annotation.dart';

part 'trend.freezed.dart';
part 'trend.g.dart';

@freezed
sealed class Trend with _$Trend {
  factory Trend({
    int? count,
    int? growthPct,
  }) = _Trend;

  factory Trend.fromJson(Map<String, dynamic> json) => _$TrendFromJson(json);
}
