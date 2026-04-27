import 'dart:async';

import 'package:flutter_boilerplate/bootstrap.dart';
import 'package:flutter_boilerplate/core/presentation/app.dart';
import 'package:flutter_boilerplate/core/utils/environment/environment.dart';

/// Default main entry point
/// In development, prefer using main_development.dart, main_staging.dart, or main_production.dart
void main() async {
  // Default to development mode if no flavor is specified
  await Environment().initConfig(Environment.dev);
  unawaited(bootstrap(() => const App()));
}

