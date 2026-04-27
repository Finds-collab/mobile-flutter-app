import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_boilerplate/core/cubit/auth_cubit.dart';
import 'package:flutter_boilerplate/core/di/injector.dart';
import 'package:flutter_boilerplate/core/presentation/routing/routes.dart';
import 'package:flutter_boilerplate/core/presentation/routing/routes.gr.dart';
import 'package:flutter_boilerplate/core/presentation/theme/theme.dart';
import 'package:flutter_boilerplate/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:flutter_boilerplate/l10n/l10n.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = getIt<AppRouter>();
    return BlocProvider(
      create: (context) => getIt<AuthCubit>()..onAppStarted(),
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (__, _) {
          return MaterialApp.router(
            routeInformationParser: appRouter.defaultRouteParser(),
            routerDelegate: appRouter.delegate(),
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.light,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) {
              return BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  switch (state.status) {
                    case AuthStatus.initial:
                      break;
                    case AuthStatus.unAuthenticated:
                      appRouter.pushAndPopUntil(
                        const IntroRoute(),
                        predicate: (route) => false,
                      );
                    case AuthStatus.authenticated:
                      appRouter.pushAndPopUntil(
                        const MainRoute(),
                        predicate: (route) => false,
                      );
                  }
                },
                builder: (context, state) {
                  if (state.status == AuthStatus.initial) {
                    return const SplashScreen();
                  }
                  return child!;
                },
              );
            },
          );
        },
      ),
    );
  }
}
