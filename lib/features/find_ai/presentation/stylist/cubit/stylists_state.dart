part of 'stylists_cubit.dart';

@freezed
sealed class StylistsState with _$StylistsState {
  const factory StylistsState.initial() = Initial;
  const factory StylistsState.loading() = Loading;
  const factory StylistsState.data({
    required StylistsResponse stylistsResponse,
  }) = Data;
  const factory StylistsState.error(String error) = Error;
}
