// lib/domain/entities/fusion_output.dart

import 'fusion_mode.dart';

/// FusionOutput exposes roll, pitch, yaw and the active fusion mode.
class FusionOutput {
  final double roll;
  final double pitch;
  final double? yaw;
  final FusionMode mode;
  final bool hasGpsHeading;
  final String gpsStatusLabel;

  const FusionOutput({
    required this.roll,
    required this.pitch,
    this.yaw,
    required this.mode,
    required this.hasGpsHeading,
    required this.gpsStatusLabel,
  });
}
