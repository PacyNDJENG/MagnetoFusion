// lib/presentation/pages/calibration_page.dart

import 'package:flutter/material.dart';
import 'package:magnetofusion/core/theme/app_theme.dart';

/// CalibrationPage explains the calibration flow and offers a guided action.
class CalibrationPage extends StatelessWidget {
  const CalibrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDeep,
      appBar: AppBar(title: const Text('Calibration guidée')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Calibration rapide', style: AppTypography.headlineMedium),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Pour une lecture précise du magnétomètre et du cap GPS, maintenez le téléphone à plat puis tournez lentement sur vous-même.',
              style: AppTypography.bodyRegular,
            ),
            const SizedBox(height: AppSpacing.lg),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Étape 1', style: AppTypography.bodyRegular.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: AppSpacing.sm),
                    Text('Placez le téléphone sur une surface plane.', style: AppTypography.bodyRegular),
                    const SizedBox(height: AppSpacing.md),
                    Text('Étape 2', style: AppTypography.bodyRegular.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: AppSpacing.sm),
                    Text('Faites un tour complet en gardant le téléphone stable.', style: AppTypography.bodyRegular),
                  ],
                ),
              ),
            ),
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Calibration lancée. Suivez les instructions à l’écran.')),
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.accentCyan),
                child: const Text('Lancer la calibration'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
