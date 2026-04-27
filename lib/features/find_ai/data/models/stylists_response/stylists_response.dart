import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_boilerplate/features/find_ai/data/models/stylists_response/item.dart';

part 'stylists_response.freezed.dart';
part 'stylists_response.g.dart';

@freezed
sealed class StylistsResponse with _$StylistsResponse {
  factory StylistsResponse({
    bool? success,
    int? page,
    int? limit,
    int? total,
    List<Item>? items,
  }) = _StylistsResponse;

  factory StylistsResponse.fromJson(Map<String, dynamic> json) =>
      _$StylistsResponseFromJson(json);
}
