part of 'finds_cubit.dart';

@freezed
sealed class FindsState with _$FindsState {
  const factory FindsState.initial() = Initial;
  const factory FindsState.loading() = Loading;
  const factory FindsState.data({
    required String scanId,
    required List<Clothe> clothes,
    required int selectedIndex,
    required String source, // "google" for Google Custom Search, "ai" for Python service
  }) = Data;
  const factory FindsState.error(String error) = Error;
}
