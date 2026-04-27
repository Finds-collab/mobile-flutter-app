import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_boilerplate/features/find_ai/data/models/trending_feed_response/compare_to.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/trending_feed_response/item.dart';
import 'package:flutter_boilerplate/features/find_ai/data/models/trending_feed_response/range.dart';

part 'trending_feed_response.freezed.dart';
part 'trending_feed_response.g.dart';

@freezed
sealed class TrendingFeedResponse with _$TrendingFeedResponse {
  factory TrendingFeedResponse({
    Range? range,
    CompareTo? compareTo,
    List<Item>? items,
  }) = _TrendingFeedResponse;

  factory TrendingFeedResponse.fromJson(Map<String, dynamic> json) =>
      _$TrendingFeedResponseFromJson(json);
}
