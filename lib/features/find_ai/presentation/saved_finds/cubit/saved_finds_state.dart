part of 'saved_finds_cubit.dart';

@freezed
sealed class SavedFindsState with _$SavedFindsState {
  const factory SavedFindsState.initial() = Initial;
  const factory SavedFindsState.loading() = Loading;
  const factory SavedFindsState.data({
    required SavedItemsResponse savedItemsResponse,
  }) = Data;
  const factory SavedFindsState.error(String error) = Error;
}
