import 'package:freezed_annotation/freezed_annotation.dart';

part 'item.freezed.dart';
part 'item.g.dart';

@freezed
sealed class Item with _$Item {
  factory Item({
    String? id,
    String? slug,
    String? title,
    String? coverImageUrl,
    String? category,
    bool? isSponsored,
    DateTime? date,
    int? likes,
  }) = _Item;

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
}
