// lib/presentation/widgets/attitude_indicator.dart

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:magnetofusion/core/constants/app_constants.dart';
import 'package:magnetofusion/core/theme/app_theme.dart';

/// AttitudeIndicator displays roll and pitch with a stylized artificial horizon.
class AttitudeIndicator extends StatelessWidget {
  final double roll;
  final double pitch;

  const AttitudeIndicator({
    super.key,
    required this.roll,
    required this.pitch,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Inclinaison', style: AppTypography.bodyRegular),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              height: 160,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Transform.rotate(
                    angle: roll * pi / 180,
                    child: Container(
                      width: double.infinity,
                      height: 100,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.accentCyan, AppColors.bgPanel],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: BorderRadius.circular(AppConstants.minCornerRadius),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    child: Text('Roll ${roll.toStringAsFixed(0)}°', style: AppTypography.label.copyWith(color: AppColors.textPrimary)),
                  ),
                  Positioned(
                    bottom: 16,
                    child: Text('Pitch ${pitch.toStringAsFixed(0)}°', style: AppTypography.label.copyWith(color: AppColors.textPrimary)),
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
