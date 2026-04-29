// lib/core/utils/madgwick_filter.dart

import 'dart:math';
import 'package:vector_math/vector_math_64.dart';

/// MadgwickFilter implements the 9-DOF AHRS update for real magnetometer values.
class MadgwickFilter {
  final double beta;
  Quaternion _q = Quaternion.identity();

  MadgwickFilter({this.beta = 0.1});

  void update(
    double gx,
    double gy,
    double gz,
    double ax,
    double ay,
    double az,
    double mx,
    double my,
    double mz,
    double dt,
  ) {
    final q1 = _q.w;
    final q2 = _q.x;
    final q3 = _q.y;
    final q4 = _q.z;

    var norm = sqrt(ax * ax + ay * ay + az * az);
    if (norm == 0) return;
    ax /= norm;
    ay /= norm;
    az /= norm;

    norm = sqrt(mx * mx + my * my + mz * mz);
    if (norm == 0) return;
    mx /= norm;
    my /= norm;
    mz /= norm;

    final q1q1 = q1 * q1;
    final q2q2 = q2 * q2;
    final q3q3 = q3 * q3;
    final q4q4 = q4 * q4;
    final _2q1 = 2.0 * q1;
    final _2q2 = 2.0 * q2;
    final _2q3 = 2.0 * q3;
    final _2q4 = 2.0 * q4;
    final q1q2 = q1 * q2;
    final q1q3 = q1 * q3;
    final q1q4 = q1 * q4;
    final q2q3 = q2 * q3;
    final q2q4 = q2 * q4;
    final q3q4 = q3 * q4;
    final _2q1q3 = 2.0 * q1 * q3;
    final _2q1q4 = 2.0 * q1 * q4;
    final _2q1q2 = 2.0 * q1 * q2;
    final _2q2q3 = 2.0 * q2 * q3;
    final _2q2q4 = 2.0 * q2 * q4;
    final _2q3q4 = 2.0 * q3 * q4;

    final hx = mx * (q1q1 + q2q2 - q3q3 - q4q4) +
        my * (_2q2q3 - _2q1q4) +
        mz * (_2q2q4 + _2q1q3);
    final hy = mx * (_2q2q3 + _2q1q4) +
        my * (q1q1 - q2q2 + q3q3 - q4q4) +
        mz * (_2q3q4 - _2q1q2);
    final _2bx = sqrt(hx * hx + hy * hy);
    final _2bz = mx * (_2q2q4 - _2q1q3) +
        my * (_2q3q4 + _2q1q2) +
        mz * (q1q1 - q2q2 - q3q3 + q4q4);
    final _4bx = 2.0 * _2bx;
    final _4bz = 2.0 * _2bz;

    final s1 = -_2q3 * (2.0 * q2q4 - _2q1q3 - ax) +
        _2q2 * (2.0 * q1q2 + _2q3q4 - ay) -
        _2bz * q3 * (_2bx * (0.5 - q3q3 - q4q4) +
            _2bz * (q2q4 - q1q3) - mx) +
        (-_2bx * q4 + _2bz * q2) *
            (_2bx * (q2q3 - q1q4) +
                _2bz * (q1q2 + q3q4) - my) +
        _2bx * q3 * (_2bx * (q1q3 + q2q4) +
            _2bz * (0.5 - q2q2 - q3q3) - mz);

    final s2 = _2q4 * (2.0 * q2q4 - _2q1q3 - ax) +
        _2q1 * (2.0 * q1q2 + _2q3q4 - ay) -
        4.0 * q2 * (1.0 - 2.0 * q2q2 - 2.0 * q3q3 - az) +
        _2bz * q4 * (_2bx * (0.5 - q3q3 - q4q4) +
            _2bz * (q2q4 - q1q3) - mx) +
        (_2bx * q3 + _2bz * q1) *
            (_2bx * (q2q3 - q1q4) +
                _2bz * (q1q2 + q3q4) - my) +
        (_2bx * q4 - _4bz * q2) *
            (_2bx * (q1q3 + q2q4) +
                _2bz * (0.5 - q2q2 - q3q3) - mz);

    final s3 = -_2q1 * (2.0 * q2q4 - _2q1q3 - ax) +
        _2q4 * (2.0 * q1q2 + _2q3q4 - ay) -
        4.0 * q3 * (1.0 - 2.0 * q2q2 - 2.0 * q3q3 - az) +
        (-_4bx * q3 - _2bz * q1) *
            (_2bx * (0.5 - q3q3 - q4q4) +
                _2bz * (q2q4 - q1q3) - mx) +
        (_2bx * q2 + _2bz * q4) *
            (_2bx * (q2q3 - q1q4) +
                _2bz * (q1q2 + q3q4) - my) +
        (_2bx * q1 - _4bz * q3) *
            (_2bx * (q1q3 + q2q4) +
                _2bz * (0.5 - q2q2 - q3q3) - mz);

    final s4 = _2q2 * (2.0 * q2q4 - _2q1q3 - ax) +
        _2q3 * (2.0 * q1q2 + _2q3q4 - ay) +
        (-_4bx * q4 + _2bz * q2) *
            (_2bx * (0.5 - q3q3 - q4q4) +
                _2bz * (q2q4 - q1q3) - mx) +
        (-_2bx * q1 + _2bz * q3) *
            (_2bx * (q2q3 - q1q4) +
                _2bz * (q1q2 + q3q4) - my) +
        _2bx * q2 * (_2bx * (q1q3 + q2q4) +
            _2bz * (0.5 - q2q2 - q3q3) - mz);

    norm = sqrt(s1 * s1 + s2 * s2 + s3 * s3 + s4 * s4);
    if (norm == 0) return;
    final recipNorm = 1.0 / norm;
    final s1n = s1 * recipNorm;
    final s2n = s2 * recipNorm;
    final s3n = s3 * recipNorm;
    final s4n = s4 * recipNorm;

    final qDot1 = 0.5 * (-q2 * gx - q3 * gy - q4 * gz) - beta * s1n;
    final qDot2 = 0.5 * (q1 * gx + q3 * gz - q4 * gy) - beta * s2n;
    final qDot3 = 0.5 * (q1 * gy - q2 * gz + q4 * gx) - beta * s3n;
    final qDot4 = 0.5 * (q1 * gz + q2 * gy - q3 * gx) - beta * s4n;

    _q = Quaternion(
      q2 + qDot2 * dt,
      q3 + qDot3 * dt,
      q4 + qDot4 * dt,
      q1 + qDot1 * dt,
    )..normalize();
  }

  double get roll {
    return atan2(2 * (_q.w * _q.x + _q.y * _q.z),
            1 - 2 * (_q.x * _q.x + _q.y * _q.y)) * 180 / pi;
  }

  double get pitch {
    return asin((2 * (_q.w * _q.y - _q.z * _q.x)).clamp(-1.0, 1.0)) * 180 / pi;
  }

  double get yaw {
    return atan2(2 * (_q.w * _q.z + _q.x * _q.y),
            1 - 2 * (_q.y * _q.y + _q.z * _q.z)) * 180 / pi;
  }
}
