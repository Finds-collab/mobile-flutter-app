part of 'trending_finds_cubit.dart';

@freezed
sealed class TrendingFindsState with _$TrendingFindsState {
  const factory TrendingFindsState.initial() = Initial;
  const factory TrendingFindsState.loading() = Loading;
  const factory TrendingFindsState.data({
    required TrendingFeedResponse trendingFeedResponse,
  }) = Data;
  const factory TrendingFindsState.error(String error) = Error;
}
