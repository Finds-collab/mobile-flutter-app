// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cookie_jar/cookie_jar.dart' as _i557;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/authentication/data/data_sources/index.dart' as _i166;
import '../../features/authentication/data/data_sources/local_data_source.dart'
    as _i632;
import '../../features/authentication/data/data_sources/remote_data_source.dart'
    as _i979;
import '../../features/authentication/data/repositories/authentication_repository.dart'
    as _i914;
import '../../features/authentication/data/repositories/index.dart' as _i590;
import '../../features/authentication/presentation/cubit/authentication_cubit.dart'
    as _i675;
import '../../features/find_ai/data/data_sources/index.dart' as _i1053;
import '../../features/find_ai/data/data_sources/remote_data_source.dart'
    as _i767;
import '../../features/find_ai/data/repositories/find_ai_repository_impl.dart'
    as _i81;
import '../../features/find_ai/presentation/blogs/cubit/blogs_cubit.dart'
    as _i802;
import '../../features/find_ai/presentation/my_finds/cubit/my_finds_cubit.dart'
    as _i692;
import '../../features/find_ai/presentation/saved_finds/cubit/saved_finds_cubit.dart'
    as _i700;
import '../../features/find_ai/presentation/scan/cubit/finds_cubit.dart'
    as _i819;
import '../../features/find_ai/presentation/stylist/cubit/stylists_cubit.dart'
    as _i96;
import '../../features/find_ai/presentation/trending_finds/cubit/trending_finds_cubit.dart'
    as _i503;
import '../cubit/auth_cubit.dart' as _i211;
import '../data/models/remote/mapper/error_response_mapper.dart' as _i1015;
import '../errors/exception/mapper/http_request_exception_mapper.dart' as _i806;
import '../network/http_service.dart' as _i944;
import '../utils/preferences/app_preferences.dart' as _i395;
import 'register_module.dart' as _i291;

// initializes the registration of main-scope dependencies inside of GetIt
Future<_i174.GetIt> $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) async {
  final gh = _i526.GetItHelper(
    getIt,
    environment,
    environmentFilter,
  );
  final registerModule = _$RegisterModule();
  await gh.factoryAsync<_i460.SharedPreferences>(
    () => registerModule.prefs,
    preResolve: true,
  );
  await gh.factoryAsync<_i557.CookieJar>(
    () => registerModule.cookieJar(),
    preResolve: true,
  );
  gh.factory<_i944.HttpService>(() => _i944.HttpService());
  gh.factory<_i1015.ErrorResponseMapper>(() => _i1015.ErrorResponseMapper());
  gh.factory<_i806.HttpRequestExceptionMapper>(
      () => _i806.HttpRequestExceptionMapper(gh<_i1015.ErrorResponseMapper>()));
  gh.factory<_i767.FindsAiRemoteDataSource>(
      () => _i767.FindsAiRemoteDataSourceImpl());
  gh.factory<_i979.AuthenticationRemoteDataSource>(
      () => _i979.AuthenticationRemoteDataSourceImpl());
  gh.factory<_i395.AppPreferences>(
      () => _i395.AppPreferences(gh<_i460.SharedPreferences>()));
  gh.factory<_i632.AuthenticationLocalDataSource>(() =>
      _i632.AuthenticationLocalDataSourceImpl(gh<_i395.AppPreferences>()));
  gh.lazySingleton<_i81.FindAiRepository>(
      () => _i81.FindAiRepository(gh<_i1053.FindsAiRemoteDataSource>()));
  gh.factory<_i802.BlogsCubit>(
      () => _i802.BlogsCubit(gh<_i81.FindAiRepository>()));
  gh.factory<_i96.StylistsCubit>(
      () => _i96.StylistsCubit(gh<_i81.FindAiRepository>()));
  gh.factory<_i700.SavedFindsCubit>(
      () => _i700.SavedFindsCubit(gh<_i81.FindAiRepository>()));
  gh.factory<_i819.FindsCubit>(
      () => _i819.FindsCubit(gh<_i81.FindAiRepository>()));
  gh.factory<_i692.MyFindsCubit>(
      () => _i692.MyFindsCubit(gh<_i81.FindAiRepository>()));
  gh.factory<_i503.TrendingFindsCubit>(
      () => _i503.TrendingFindsCubit(gh<_i81.FindAiRepository>()));
  gh.lazySingleton<_i914.AuthenticationRepository>(
      () => _i914.AuthenticationRepository(
            gh<_i166.AuthenticationRemoteDataSource>(),
            gh<_i166.AuthenticationLocalDataSource>(),
          ));
  gh.factory<_i211.AuthCubit>(
      () => _i211.AuthCubit(gh<_i590.AuthenticationRepository>()));
  gh.factory<_i675.AuthenticationCubit>(
      () => _i675.AuthenticationCubit(gh<_i590.AuthenticationRepository>()));
  return getIt;
}

class _$RegisterModule extends _i291.RegisterModule {}
