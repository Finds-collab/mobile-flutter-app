import 'package:freezed_annotation/freezed_annotation.dart';

part 'compare_to.freezed.dart';
part 'compare_to.g.dart';

@freezed
sealed class CompareTo with _$CompareTo {
  factory CompareTo({
    DateTime? start,
    DateTime? end,
    int? days,
  }) = _CompareTo;

  factory CompareTo.fromJson(Map<String, dynamic> json) =>
      _$CompareToFromJson(json);
}
