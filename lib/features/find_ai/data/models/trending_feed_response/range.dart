import 'package:freezed_annotation/freezed_annotation.dart';

part 'range.freezed.dart';
part 'range.g.dart';

@freezed
sealed class Range with _$Range {
  factory Range({
    DateTime? start,
    DateTime? end,
    int? days,
  }) = _Range;

  factory Range.fromJson(Map<String, dynamic> json) => _$RangeFromJson(json);
}
