// lib/presentation/widgets/metric_card.dart

import 'package:flutter/material.dart';
import 'package:magnetofusion/core/theme/app_theme.dart';

/// MetricCard shows a numeric value with an explicit axis label.
class MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;

  const MetricCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTypography.bodyRegular),
            const SizedBox(height: AppSpacing.sm),
            Text(value, style: AppTypography.metric),
            const SizedBox(height: AppSpacing.xs),
            Text(subtitle, style: AppTypography.label.copyWith(color: AppColors.textMuted)),
          ],
        ),
      ),
    );
  }
}
