// lib/core/utils/complementary_filter.dart

import 'dart:math';

/// ComplementaryFilter stabilizes roll and pitch from the accelerometer.
class ComplementaryFilter {
  static const double alpha = 0.98;
  double _roll = 0.0;
  double _pitch = 0.0;

  void update(double ax, double ay, double az, double dt) {
    final accelRoll = atan2(ay, az) * 180 / pi;
    final accelPitch = atan2(-ax, sqrt(ay * ay + az * az)) * 180 / pi;
    _roll = alpha * _roll + (1 - alpha) * accelRoll;
    _pitch = alpha * _pitch + (1 - alpha) * accelPitch;
  }

  double get roll => _roll;
  double get pitch => _pitch;
}
