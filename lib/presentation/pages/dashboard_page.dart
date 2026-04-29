// lib/presentation/pages/dashboard_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:magnetofusion/core/theme/app_theme.dart';
import 'package:magnetofusion/domain/entities/fusion_mode.dart';
import 'package:magnetofusion/presentation/providers/settings_provider.dart';
import 'package:magnetofusion/presentation/providers/sensor_provider.dart';
import 'package:magnetofusion/presentation/widgets/attitude_indicator.dart';
import 'package:magnetofusion/presentation/widgets/compass_widget.dart';
import 'package:magnetofusion/presentation/widgets/fusion_mode_badge.dart';
import 'package:magnetofusion/presentation/widgets/gps_status_card.dart';
import 'package:magnetofusion/presentation/widgets/metric_card.dart';
import 'package:magnetofusion/presentation/widgets/sensor_status_bar.dart';
import 'package:magnetofusion/presentation/widgets/axis_chart.dart';

/// DashboardPage exposes the live sensor fusion values and ergonomic controls.
class DashboardPage extends ConsumerWidget {
  final FusionMode initialMode;

  const DashboardPage({super.key, required this.initialMode});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fusedData = ref.watch(fusedDataProvider);
    final settings = ref.watch(settingsProvider);
    final paused = settings.paused;
    final interfaceMode = settings.interfaceMode;

    return Scaffold(
      backgroundColor: AppColors.bgDeep,
      appBar: AppBar(
        title: const Text('Tableau de bord'),
        actions: [
          IconButton(
            icon: Icon(interfaceMode == InterfaceMode.beginner ? Icons.visibility : Icons.analytics),
            onPressed: ref.read(settingsProvider.notifier).toggleMode,
            tooltip: interfaceMode == InterfaceMode.beginner ? 'Mode Expert' : 'Mode Débutant',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: fusedData.when(
            data: (fusionOutput) {
              return Column(
                children: [
                  SensorStatusBar(
                    accelActive: true,
                    gyroActive: fusionOutput.mode != FusionMode.accelOnly,
                    magActive: fusionOutput.mode == FusionMode.nineDoF,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  FusionModeBadge(mode: fusionOutput.mode),
                  const SizedBox(height: AppSpacing.md),
                  Expanded(
                    child: ListView(
                      children: [
                        CompassWidget(
                          heading: fusionOutput.yaw,
                          label: fusionOutput.mode == FusionMode.nineDoF
                              ? 'Nord magnétique'
                              : 'Cap GPS (en mouvement)',
                        ),
                        const SizedBox(height: AppSpacing.md),
                        AttitudeIndicator(roll: fusionOutput.roll, pitch: fusionOutput.pitch),
                        const SizedBox(height: AppSpacing.md),
                        if (interfaceMode == InterfaceMode.expert) ...[
                          AxisChart(
                            title: 'Inclinaison X/Y/Z',
                            xValue: fusionOutput.roll,
                            yValue: fusionOutput.pitch,
                            zValue: fusionOutput.yaw ?? 0,
                          ),
                          const SizedBox(height: AppSpacing.md),
                        ],
                        Row(
                          children: [
                            Expanded(
                              child: MetricCard(
                                title: 'Roll',
                                value: '${fusionOutput.roll.toStringAsFixed(1)}°',
                                subtitle: 'Inclinaison latérale',
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: MetricCard(
                                title: 'Pitch',
                                value: '${fusionOutput.pitch.toStringAsFixed(1)}°',
                                subtitle: 'Inclinaison avant/arrière',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        GpsStatusCard(
                          speedKmh: 0,
                          statusLabel: fusionOutput.gpsStatusLabel,
                          validHeading: fusionOutput.hasGpsHeading,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: ref.read(settingsProvider.notifier).togglePause,
                                style: ElevatedButton.styleFrom(backgroundColor: AppColors.accentAmber),
                                child: Text(paused ? 'Reprendre' : 'Pause'),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: ref.read(settingsProvider.notifier).reset,
                                style: ElevatedButton.styleFrom(backgroundColor: AppColors.accentRed),
                                child: const Text('Reset'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  Navigator.of(context).pushNamed('/calibration');
                                },
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: AppColors.accentCyan),
                                ),
                                child: const Text('Calibration'),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  Navigator.of(context).pushNamed('/about');
                                },
                                child: const Text('À propos'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator(color: AppColors.accentCyan)),
            error: (error, _) => Center(
              child: Text('Erreur de fusion', style: AppTypography.bodyRegular),
            ),
          ),
        ),
      ),
    );
  }
}
