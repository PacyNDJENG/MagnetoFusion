// lib/presentation/widgets/fusion_mode_badge.dart

import 'package:flutter/material.dart';
import 'package:magnetofusion/core/constants/app_constants.dart';
import 'package:magnetofusion/core/theme/app_theme.dart';
import 'package:magnetofusion/domain/entities/fusion_mode.dart';

/// FusionModeBadge displays the active fusion mode with color-coded ergonomics.
class FusionModeBadge extends StatelessWidget {
  final FusionMode mode;

  const FusionModeBadge({
    super.key,
    required this.mode,
  });

  String get label {
    return switch (mode) {
      FusionMode.nineDoF => '9-DOF COMPLET',
      FusionMode.sixDoF => '6-DOF — Sans magnéto',
      FusionMode.accelGps => 'ACCEL + GPS',
      FusionMode.accelOnly => 'ACCEL SEUL — Cap indisponible',
    };
  }

  Color get badgeColor {
    return switch (mode) {
      FusionMode.nineDoF => AppColors.accentCyan,
      FusionMode.sixDoF => AppColors.accentAmber,
      FusionMode.accelGps => AppColors.accentAmber,
      FusionMode.accelOnly => AppColors.accentRed,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(AppConstants.minCornerRadius),
        border: Border.all(color: badgeColor.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: AppTypography.bodyRegular.copyWith(
          color: badgeColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
