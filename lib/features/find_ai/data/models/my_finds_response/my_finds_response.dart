import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_boilerplate/features/find_ai/data/models/my_finds_response/item.dart';

part 'my_finds_response.freezed.dart';
part 'my_finds_response.g.dart';

@freezed
sealed class MyFindsResponse with _$MyFindsResponse {
  factory MyFindsResponse({
    bool? success,
    List<Item>? items,
    String? nextCursor,
  }) = _MyFindsResponse;

  factory MyFindsResponse.fromJson(Map<String, dynamic> json) =>
      _$MyFindsResponseFromJson(json);
}
