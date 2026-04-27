import 'dart:async';

import 'package:flutter_boilerplate/bootstrap.dart';
import 'package:flutter_boilerplate/core/presentation/app.dart';
import 'package:flutter_boilerplate/core/utils/environment/environment.dart';

void main() async {
  await Environment().initConfig(Environment.staging);
  unawaited(bootstrap(() => const App()));
}
