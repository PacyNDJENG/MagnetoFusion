// lib/presentation/widgets/sensor_status_bar.dart

import 'package:flutter/material.dart';
import 'package:magnetofusion/core/constants/app_constants.dart';
import 'package:magnetofusion/core/theme/app_theme.dart';

/// SensorStatusBar shows live availability for accelerometer, gyroscope and magnetometer.
class SensorStatusBar extends StatelessWidget {
  final bool accelActive;
  final bool gyroActive;
  final bool magActive;

  const SensorStatusBar({
    super.key,
    required this.accelActive,
    required this.gyroActive,
    required this.magActive,
  });

  Widget _buildBadge(String label, bool active) {
    return Row(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          width: AppConstants.sensorPulseRadius * (active ? 2.2 : 1.0),
          height: AppConstants.sensorPulseRadius * (active ? 2.2 : 1.0),
          decoration: BoxDecoration(
            color: active ? AppColors.accentGreen : AppColors.textMuted,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Text(
          label,
          style: AppTypography.bodyRegular.copyWith(
            color: active ? AppColors.textPrimary : AppColors.textMuted,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppConstants.statusBarHeight,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: const BoxDecoration(
        color: AppColors.bgPanel,
        borderRadius: BorderRadius.all(Radius.circular(AppConstants.minCornerRadius)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildBadge('Accéléro', accelActive),
          _buildBadge('Gyro', gyroActive),
          _buildBadge('Magnéto', magActive),
        ],
      ),
    );
  }
}
