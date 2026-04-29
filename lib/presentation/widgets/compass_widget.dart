// lib/presentation/widgets/compass_widget.dart

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:magnetofusion/core/theme/app_theme.dart';

/// CompassWidget provides a visual heading display with a north indicator.
class CompassWidget extends StatelessWidget {
  final double? heading;
  final String label;

  const CompassWidget({
    super.key,
    required this.heading,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final effective = heading ?? 0.0;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppTypography.bodyRegular),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              height: 180,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Transform.rotate(
                    angle: -(effective) * pi / 180,
                    child: Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [AppColors.bgPanel, AppColors.bgCard],
                          center: Alignment(-0.2, -0.2),
                        ),
                        border: Border.all(color: AppColors.textMuted.withValues(alpha: 0.18), width: 2),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 24,
                    child: Icon(Icons.arrow_upward, color: AppColors.accentRed, size: 28),
                  ),
                  Positioned(
                    bottom: 24,
                    child: Text(
                      effective.isNaN ? '—' : '${effective.toStringAsFixed(0)}°',
                      style: AppTypography.metric,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
