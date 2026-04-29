// lib/core/utils/sensor_capability_detector.dart

import 'package:sensors_plus/sensors_plus.dart';
import 'package:magnetofusion/domain/entities/fusion_mode.dart';

class SensorCapabilityDetector {
  static Future<FusionMode> detect() async {
    bool hasAccel = false;
    bool hasGyro = false;
    bool hasMag = false;

    try {
      await accelerometerEventStream()
          .timeout(const Duration(seconds: 2))
          .first;
      hasAccel = true;
    } catch (_) {}

    try {
      await gyroscopeEventStream()
          .timeout(const Duration(seconds: 2))
          .first;
      hasGyro = true;
    } catch (_) {}

    try {
      await magnetometerEventStream()
          .timeout(const Duration(seconds: 2))
          .first;
      hasMag = true;
    } catch (_) {}

    if (hasAccel && hasGyro && hasMag) return FusionMode.nineDoF;
    if (hasAccel && hasGyro) return FusionMode.sixDoF;
    if (hasAccel) return FusionMode.accelGps;
    return FusionMode.accelOnly;
  }
}
