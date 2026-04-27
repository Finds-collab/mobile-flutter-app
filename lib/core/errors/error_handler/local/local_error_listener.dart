import 'package:flutter/material.dart';
import 'package:flutter_boilerplate/core/errors/error_handler/error_listener.dart';

abstract class LocalErrorListener extends ErrorListener {
  void onSharedPreferenceError(BuildContext context, String message);

  void onMappingPreferenceError(BuildContext context, String message);
}
