import 'package:freezed_annotation/freezed_annotation.dart';

part 'item.freezed.dart';
part 'item.g.dart';

@freezed
sealed class Item with _$Item {
  factory Item({
    String? id,
    String? name,
    String? handle,
    String? bio,
    String? rawBio,
    String? avatarUrl,
    int? followersCount,
    bool? isVerified,
    bool? isFollowing,
    DateTime? createdAt,
  }) = _Item;

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
}
