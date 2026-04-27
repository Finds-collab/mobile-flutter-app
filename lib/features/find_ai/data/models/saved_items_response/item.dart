import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_boilerplate/features/find_ai/data/models/saved_items_response/point.dart';

part 'item.freezed.dart';
part 'item.g.dart';

@freezed
sealed class Item with _$Item {
  factory Item({
    String? id,
    String? scanId,
    String? clothingId,
    DateTime? savedAt,
    DateTime? createdAtScan,
    String? label,
    String? color,
    String? gender,
    String? brand,
    String? title,
    String? productName,
    String? sellerName,
    String? link,
    String? image,
    String? sourceImage,
    List<Point>? points,
  }) = _Item;

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
}
