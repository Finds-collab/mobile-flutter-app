import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_boilerplate/features/find_ai/data/models/trending_feed_response/trend.dart';

part 'item.freezed.dart';
part 'item.g.dart';

@freezed
sealed class Item with _$Item {
  factory Item({
    String? id,
    String? scanId,
    String? clothingId,
    String? image,
    String? title,
    String? brand,
    String? href,
    String? cta,
    String? tag,
    bool? sponsored,
    Trend? trend,
  }) = _Item;

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
}
