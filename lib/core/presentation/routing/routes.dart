import 'package:auto_route/auto_route.dart';
import 'package:flutter_boilerplate/core/presentation/routing/routes.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => RouteType.custom(
      transitionsBuilder:
          TransitionsBuilders.slideLeftWithFade,); //.cupertino, .adaptive ..etc

  @override
  List<AutoRoute> get routes => [
        //Authenticated Routes
        AutoRoute(
          page: MainRoute.page,
          initial: true,
          children: [
            AutoRoute(path: '', page: MainBodyRoute.page),
            AutoRoute(path: 'blogs', page: BlogsRoute.page),
            AutoRoute(path: 'blog-content', page: BlogContentRoute.page),
            AutoRoute(path: 'saved-finds', page: SavedFindsRoute.page),
            AutoRoute(path: 'my-account', page: MyAccountRoute.page),
          ],
        ),
        AutoRoute(path: '/finds-ai', page: FindAiRoute.page),

        //Unauthenticated Routes
        AutoRoute(path: '/intro', page: IntroRoute.page),
        AutoRoute(path: '/auth', page: AuthenticationRoute.page),
        AutoRoute(path: '/forgot-password', page: ForgotPasswordRoute.page),
        AutoRoute(path: '/create-password', page: CreatePasswordRoute.page),
      ];

  @override
  List<AutoRouteGuard> get guards => [];
}
