part of 'my_finds_cubit.dart';

@freezed
sealed class MyFindsState with _$MyFindsState {
  const factory MyFindsState.initial() = Initial;
  const factory MyFindsState.loading() = Loading;
  const factory MyFindsState.data({
    required MyFindsResponse myFindsResponse,
  }) = Data;
  const factory MyFindsState.error(String error) = Error;
}
