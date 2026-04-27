// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i12;
import 'package:flutter/material.dart' as _i13;
import 'package:flutter_boilerplate/core/presentation/main_screen.dart' as _i8;
import 'package:flutter_boilerplate/features/authentication/presentation/screens/authentication_screen.dart'
    as _i1;
import 'package:flutter_boilerplate/features/authentication/presentation/screens/create_password_screen.dart'
    as _i4;
import 'package:flutter_boilerplate/features/authentication/presentation/screens/forgot_password_screen.dart'
    as _i6;
import 'package:flutter_boilerplate/features/find_ai/presentation/blogs/views/blog_content_screen.dart'
    as _i2;
import 'package:flutter_boilerplate/features/find_ai/presentation/blogs/views/blogs_screen.dart'
    as _i3;
import 'package:flutter_boilerplate/features/find_ai/presentation/my_account/views/my_account_screen.dart'
    as _i9;
import 'package:flutter_boilerplate/features/find_ai/presentation/saved_finds/views/saved_finds_screen.dart'
    as _i10;
import 'package:flutter_boilerplate/features/find_ai/presentation/scan/screens/find_ai_screen.dart'
    as _i5;
import 'package:flutter_boilerplate/features/find_ai/presentation/stylist/views/stylists_screen.dart'
    as _i11;
import 'package:flutter_boilerplate/features/onboarding/presentation/screens/intro_screen.dart'
    as _i7;

/// generated route for
/// [_i1.AuthenticationScreen]
class AuthenticationRoute extends _i12.PageRouteInfo<void> {
  const AuthenticationRoute({List<_i12.PageRouteInfo>? children})
    : super(AuthenticationRoute.name, initialChildren: children);

  static const String name = 'AuthenticationRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return _i12.WrappedRoute(child: const _i1.AuthenticationScreen());
    },
  );
}

/// generated route for
/// [_i2.BlogContentScreen]
class BlogContentRoute extends _i12.PageRouteInfo<BlogContentRouteArgs> {
  BlogContentRoute({
    required String blogSlug,
    _i13.Key? key,
    List<_i12.PageRouteInfo>? children,
  }) : super(
         BlogContentRoute.name,
         args: BlogContentRouteArgs(blogSlug: blogSlug, key: key),
         initialChildren: children,
       );

  static const String name = 'BlogContentRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<BlogContentRouteArgs>();
      return _i2.BlogContentScreen(blogSlug: args.blogSlug, key: args.key);
    },
  );
}

class BlogContentRouteArgs {
  const BlogContentRouteArgs({required this.blogSlug, this.key});

  final String blogSlug;

  final _i13.Key? key;

  @override
  String toString() {
    return 'BlogContentRouteArgs{blogSlug: $blogSlug, key: $key}';
  }
}

/// generated route for
/// [_i3.BlogsScreen]
class BlogsRoute extends _i12.PageRouteInfo<void> {
  const BlogsRoute({List<_i12.PageRouteInfo>? children})
    : super(BlogsRoute.name, initialChildren: children);

  static const String name = 'BlogsRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i3.BlogsScreen();
    },
  );
}

/// generated route for
/// [_i4.CreatePasswordScreen]
class CreatePasswordRoute extends _i12.PageRouteInfo<CreatePasswordRouteArgs> {
  CreatePasswordRoute({
    required String email,
    _i13.Key? key,
    List<_i12.PageRouteInfo>? children,
  }) : super(
         CreatePasswordRoute.name,
         args: CreatePasswordRouteArgs(email: email, key: key),
         initialChildren: children,
       );

  static const String name = 'CreatePasswordRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreatePasswordRouteArgs>();
      return _i12.WrappedRoute(
        child: _i4.CreatePasswordScreen(args.email, key: args.key),
      );
    },
  );
}

class CreatePasswordRouteArgs {
  const CreatePasswordRouteArgs({required this.email, this.key});

  final String email;

  final _i13.Key? key;

  @override
  String toString() {
    return 'CreatePasswordRouteArgs{email: $email, key: $key}';
  }
}

/// generated route for
/// [_i5.FindAiScreen]
class FindAiRoute extends _i12.PageRouteInfo<FindAiRouteArgs> {
  FindAiRoute({
    required String imagePath,
    _i13.Key? key,
    List<_i12.PageRouteInfo>? children,
  }) : super(
         FindAiRoute.name,
         args: FindAiRouteArgs(imagePath: imagePath, key: key),
         initialChildren: children,
       );

  static const String name = 'FindAiRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FindAiRouteArgs>();
      return _i12.WrappedRoute(
        child: _i5.FindAiScreen(imagePath: args.imagePath, key: args.key),
      );
    },
  );
}

class FindAiRouteArgs {
  const FindAiRouteArgs({required this.imagePath, this.key});

  final String imagePath;

  final _i13.Key? key;

  @override
  String toString() {
    return 'FindAiRouteArgs{imagePath: $imagePath, key: $key}';
  }
}

/// generated route for
/// [_i6.ForgotPasswordScreen]
class ForgotPasswordRoute extends _i12.PageRouteInfo<void> {
  const ForgotPasswordRoute({List<_i12.PageRouteInfo>? children})
    : super(ForgotPasswordRoute.name, initialChildren: children);

  static const String name = 'ForgotPasswordRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return _i12.WrappedRoute(child: const _i6.ForgotPasswordScreen());
    },
  );
}

/// generated route for
/// [_i7.IntroScreen]
class IntroRoute extends _i12.PageRouteInfo<void> {
  const IntroRoute({List<_i12.PageRouteInfo>? children})
    : super(IntroRoute.name, initialChildren: children);

  static const String name = 'IntroRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i7.IntroScreen();
    },
  );
}

/// generated route for
/// [_i8.MainBody]
class MainBodyRoute extends _i12.PageRouteInfo<void> {
  const MainBodyRoute({List<_i12.PageRouteInfo>? children})
    : super(MainBodyRoute.name, initialChildren: children);

  static const String name = 'MainBodyRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i8.MainBody();
    },
  );
}

/// generated route for
/// [_i8.MainScreen]
class MainRoute extends _i12.PageRouteInfo<void> {
  const MainRoute({List<_i12.PageRouteInfo>? children})
    : super(MainRoute.name, initialChildren: children);

  static const String name = 'MainRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i8.MainScreen();
    },
  );
}

/// generated route for
/// [_i9.MyAccountScreen]
class MyAccountRoute extends _i12.PageRouteInfo<void> {
  const MyAccountRoute({List<_i12.PageRouteInfo>? children})
    : super(MyAccountRoute.name, initialChildren: children);

  static const String name = 'MyAccountRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i9.MyAccountScreen();
    },
  );
}

/// generated route for
/// [_i10.SavedFindsScreen]
class SavedFindsRoute extends _i12.PageRouteInfo<void> {
  const SavedFindsRoute({List<_i12.PageRouteInfo>? children})
    : super(SavedFindsRoute.name, initialChildren: children);

  static const String name = 'SavedFindsRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i10.SavedFindsScreen();
    },
  );
}

/// generated route for
/// [_i11.StylistsScreen]
class StylistsRoute extends _i12.PageRouteInfo<void> {
  const StylistsRoute({List<_i12.PageRouteInfo>? children})
    : super(StylistsRoute.name, initialChildren: children);

  static const String name = 'StylistsRoute';

  static _i12.PageInfo page = _i12.PageInfo(
    name,
    builder: (data) {
      return const _i11.StylistsScreen();
    },
  );
}
