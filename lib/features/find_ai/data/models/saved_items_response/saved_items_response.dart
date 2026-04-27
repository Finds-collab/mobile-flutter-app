import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_boilerplate/features/find_ai/data/models/saved_items_response/item.dart';

part 'saved_items_response.freezed.dart';
part 'saved_items_response.g.dart';

@freezed
sealed class SavedItemsResponse with _$SavedItemsResponse {
  factory SavedItemsResponse({
    bool? success,
    List<Item>? items,
  }) = _SavedItemsResponse;

  factory SavedItemsResponse.fromJson(Map<String, dynamic> json) =>
      _$SavedItemsResponseFromJson(json);
}
