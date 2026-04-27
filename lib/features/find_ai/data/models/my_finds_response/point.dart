import 'package:freezed_annotation/freezed_annotation.dart';

part 'point.freezed.dart';
part 'point.g.dart';

@freezed
sealed class Point with _$Point {
  factory Point({
    double? x,
    double? y,
    @JsonKey(name: '_id') String? id,
  }) = _Point;

  factory Point.fromJson(Map<String, dynamic> json) => _$PointFromJson(json);
}
