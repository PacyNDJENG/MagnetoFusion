// lib/presentation/widgets/axis_chart.dart

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:magnetofusion/core/theme/app_theme.dart';

/// AxisChart visualizes X, Y, Z values with a minimalist line chart.
class AxisChart extends StatelessWidget {
  final double xValue;
  final double yValue;
  final double zValue;
  final String title;

  const AxisChart({
    super.key,
    required this.xValue,
    required this.yValue,
    required this.zValue,
    required this.title,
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
            SizedBox(
              height: 120,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(show: false),
                  lineBarsData: [
                    _lineBar(xValue, AppColors.accentRed),
                    _lineBar(yValue, AppColors.accentGreen),
                    _lineBar(zValue, AppColors.accentCyan),
                  ],
                  minY: -180,
                  maxY: 180,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _legend('X', AppColors.accentRed),
                _legend('Y', AppColors.accentGreen),
                _legend('Z', AppColors.accentCyan),
              ],
            ),
          ],
        ),
      ),
    );
  }

  LineChartBarData _lineBar(double value, Color color) {
    return LineChartBarData(
      spots: [
        FlSpot(0, 0),
        FlSpot(1, value.clamp(-180, 180)),
      ],
      isCurved: true,
      color: color,
      barWidth: 3,
      dotData: FlDotData(show: false),
    );
  }

  Widget _legend(String label, Color color) {
    return Row(
      children: [
        Container(width: 14, height: 4, color: color),
        const SizedBox(width: AppSpacing.xs),
        Text(label, style: AppTypography.bodyRegular),
      ],
    );
  }
}
