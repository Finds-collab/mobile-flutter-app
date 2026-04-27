import 'package:flutter_boilerplate/core/di/injector.config.dart';
import 'package:flutter_boilerplate/core/presentation/routing/routes.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: r'$initGetIt', // default
  preferRelativeImports: true, // default
  asExtension: false, // default
)
Future<void> configureDependencies() async {
  await $initGetIt(getIt);
  getIt.registerSingleton<AppRouter>(AppRouter());
}
