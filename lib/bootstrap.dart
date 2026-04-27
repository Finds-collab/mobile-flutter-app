import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_boilerplate/core/di/injector.dart';

class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    log('onChange(${bloc.runtimeType}, $change)');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    log('onError(${bloc.runtimeType}, $error, $stackTrace)');
    super.onError(bloc, error, stackTrace);
  }
}

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  WidgetsFlutterBinding.ensureInitialized();
  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack);
    // Camera errors will be handled by the CameraWidget itself
  };

  Bloc.observer = const AppBlocObserver();

  // Add cross-flavor configuration here with timeout
  try {
    await configureDependencies().timeout(
      const Duration(seconds: 10),
      onTimeout: () {
        log('WARNING: configureDependencies timed out, continuing anyway');
      },
    );
  } catch (e, stackTrace) {
    log('ERROR: configureDependencies failed: $e', error: e, stackTrace: stackTrace);
    // Continue anyway - app might still work
  }

  runApp(await builder());
}
