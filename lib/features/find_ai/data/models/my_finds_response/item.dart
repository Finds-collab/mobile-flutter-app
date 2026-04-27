import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_boilerplate/features/find_ai/data/models/my_finds_response/point.dart';

part 'item.freezed.dart';
part 'item.g.dart';

@freezed
sealed class Item with _$Item {
  factory Item({
    String? id,
    String? scanId,
    String? clothingId,
    DateTime? createdAt,
    String? label,
    String? color,
    String? gender,
    String? productName,
    String? sellerName,
    String? link,
    String? image,
    String? sourceImage,
    List<Point>? points,
    double? confidence,
    String? brand,
  }) = _Item;

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
}
