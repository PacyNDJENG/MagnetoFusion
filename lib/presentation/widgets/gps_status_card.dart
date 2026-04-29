// lib/presentation/widgets/gps_status_card.dart

import 'package:flutter/material.dart';
import 'package:magnetofusion/core/theme/app_theme.dart';

/// GpsStatusCard provides a clear GPS heading status and speed indication.
class GpsStatusCard extends StatelessWidget {
  final double speedKmh;
  final String statusLabel;
  final bool validHeading;

  const GpsStatusCard({
    super.key,
    required this.speedKmh,
    required this.statusLabel,
    required this.validHeading,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('GPS', style: AppTypography.bodyRegular),
            const SizedBox(height: AppSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(speedKmh.toStringAsFixed(1) + ' km/h', style: AppTypography.metric),
                Icon(
                  validHeading ? Icons.check_circle : Icons.error,
                  color: validHeading ? AppColors.accentGreen : AppColors.accentAmber,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(statusLabel, style: AppTypography.bodyRegular.copyWith(color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}
