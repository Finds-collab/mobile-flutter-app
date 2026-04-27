import 'package:flutter/material.dart';
import 'package:flutter_boilerplate/gen/assets.gen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Assets.images.svg.findsLogo.svg(width: 155),
      ),
    );
  }
}
