// lib/presentation/pages/about_page.dart

import 'package:flutter/material.dart';
import 'package:magnetofusion/core/theme/app_theme.dart';

/// AboutPage documents the sensor fusion model and ergonomics used.
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDeep,
      appBar: AppBar(title: const Text('À propos')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: ListView(
          children: [
            Text('MagnetoFusion', style: AppTypography.titleLarge),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Cette application respecte les principes d’ergonomie : visibilité du système, correspondance au monde réel et prévention des erreurs.',
              style: AppTypography.bodyRegular,
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Capteurs utilisés', style: AppTypography.headlineMedium),
            const SizedBox(height: AppSpacing.sm),
            const Text(
              '• Accéléromètre : roll et pitch\n'
              '• Gyroscope : intégration angulaire\n'
              '• Magnétomètre : cap réel\n'
              '• GPS : position et cap en mouvement',
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Modes de fusion', style: AppTypography.headlineMedium),
            const SizedBox(height: AppSpacing.sm),
            const Text(
              '• 9-DOF COMPLET : accel + gyro + mag\n'
              '• 6-DOF — Sans magnéto : accel + gyro\n'
              '• ACCEL + GPS : accel seul + cap GPS\n'
              '• ACCEL SEUL : cap indisponible',
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Ergonomie', style: AppTypography.headlineMedium),
            const SizedBox(height: AppSpacing.sm),
            Text('Chaque écran affiche l’état des capteurs en direct, le mode actif et des labels français explicites.', style: AppTypography.bodyRegular),
          ],
        ),
      ),
    );
  }
}
