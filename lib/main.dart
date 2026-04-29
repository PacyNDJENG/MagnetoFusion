// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:magnetofusion/core/theme/app_theme.dart';
import 'package:magnetofusion/presentation/pages/about_page.dart';
import 'package:magnetofusion/presentation/pages/calibration_page.dart';
import 'package:magnetofusion/presentation/pages/splash_page.dart';

void main() {
  runApp(const ProviderScope(child: MagnetoFusionApp()));
}

class MagnetoFusionApp extends StatelessWidget {
  const MagnetoFusionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MagnetoFusion',
      theme: AppTheme.dark,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/calibration': (context) => const CalibrationPage(),
        '/about': (context) => const AboutPage(),
      },
    );
  }
}
