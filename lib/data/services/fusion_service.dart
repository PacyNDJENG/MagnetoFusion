// lib/data/services/fusion_service.dart

import 'dart:async';
import 'dart:math';

import 'package:sensors_plus/sensors_plus.dart';
import 'package:geolocator/geolocator.dart';
import 'package:magnetofusion/core/utils/complementary_filter.dart';
import 'package:magnetofusion/core/utils/gps_heading_validator.dart';
import 'package:magnetofusion/core/utils/madgwick_filter.dart';
import 'package:magnetofusion/core/utils/sensor_capability_detector.dart';
import 'package:magnetofusion/domain/entities/fusion_mode.dart';
import 'package:magnetofusion/domain/entities/fusion_output.dart';
import 'package:magnetofusion/domain/entities/gps_data.dart';
import 'package:magnetofusion/data/services/accelerometer_service.dart';
import 'package:magnetofusion/data/services/gyroscope_service.dart';
import 'package:magnetofusion/data/services/magnetometer_service.dart';
import 'package:magnetofusion/data/services/gps_service.dart';

/// FusionService orchestre la fusion de capteurs en fonction du mode.
class FusionService {
  final AccelerometerService _accelService;
  final GyroscopeService _gyroService;
  final MagnetometerService _magService;
  final GpsService _gpsService;

  final ComplementaryFilter _complementaryFilter = ComplementaryFilter();
  final MadgwickFilter _madgwickFilter = MadgwickFilter();

  FusionService({
    AccelerometerService? accelerometerService,
    GyroscopeService? gyroscopeService,
    MagnetometerService? magnetometerService,
    GpsService? gpsService,
  })  : _accelService = accelerometerService ?? AccelerometerService(),
        _gyroService = gyroscopeService ?? GyroscopeService(),
        _magService = magnetometerService ?? MagnetometerService(),
        _gpsService = gpsService ?? GpsService();

  Future<FusionMode> detectMode() => SensorCapabilityDetector.detect();

  Stream<FusionOutput> fusionStream() async* {
    final mode = await detectMode();
    late final StreamSubscription<AccelerometerEvent> accelSub;
    late final StreamSubscription<GyroscopeEvent> gyroSub;
    late final StreamSubscription<MagnetometerEvent> magSub;
    late final StreamSubscription<Position> gpsSub;

    final controller = StreamController<FusionOutput>(
      onCancel: () async {
        await accelSub.cancel();
        await gyroSub.cancel();
        await magSub.cancel();
        await gpsSub.cancel();
      },
    );

    GpsData gpsData = const GpsData(latitude: 0, longitude: 0, speedKmh: 0, bearing: null);
    AccelerometerEvent? latestAccel;
    GyroscopeEvent? latestGyro;
    MagnetometerEvent? latestMag;
    double roll = 0;
    double pitch = 0;
    double? yaw;
    double lastTimestamp = DateTime.now().millisecondsSinceEpoch / 1000;

    void emit() {
      controller.add(FusionOutput(
        roll: roll,
        pitch: pitch,
        yaw: yaw,
        mode: mode,
        hasGpsHeading: GpsHeadingValidator.isValid(gpsData.speedKmh),
        gpsStatusLabel: GpsHeadingValidator.statusLabel(gpsData.speedKmh),
      ));
    }

    void updateFromAccelerometer(AccelerometerEvent event) {
      latestAccel = event;
      final now = DateTime.now().millisecondsSinceEpoch / 1000;
      final dt = (now - lastTimestamp).clamp(0.0, 0.5);
      lastTimestamp = now;

      if (mode == FusionMode.accelGps) {
        _complementaryFilter.update(event.x, event.y, event.z, dt);
        roll = _complementaryFilter.roll;
        pitch = _complementaryFilter.pitch;
        yaw = GpsHeadingValidator.isValid(gpsData.speedKmh) ? gpsData.bearing : null;
      } else if (mode == FusionMode.accelOnly) {
        roll = atan2(event.y, event.z) * 180 / pi;
        pitch = atan2(-event.x, sqrt(event.y * event.y + event.z * event.z)) * 180 / pi;
        yaw = null;
      } else if (mode == FusionMode.sixDoF) {
        roll = atan2(event.y, event.z) * 180 / pi;
        pitch = atan2(-event.x, sqrt(event.y * event.y + event.z * event.z)) * 180 / pi;
      }
      emit();
    }

    void updateFromGyroscope(GyroscopeEvent event) {
      latestGyro = event;
      if (mode == FusionMode.sixDoF || mode == FusionMode.nineDoF) {
        final now = DateTime.now().millisecondsSinceEpoch / 1000;
        final dt = (now - lastTimestamp).clamp(0.0, 0.5);
        lastTimestamp = now;

        if (mode == FusionMode.sixDoF) {
          final integratedYaw = yaw ?? 0.0;
          yaw = integratedYaw + event.z * dt * 180 / pi;
        }

        if (mode == FusionMode.nineDoF && latestAccel != null && latestMag != null) {
          _madgwickFilter.update(
            event.x,
            event.y,
            event.z,
            latestAccel!.x,
            latestAccel!.y,
            latestAccel!.z,
            latestMag!.x,
            latestMag!.y,
            latestMag!.z,
            dt,
          );
          roll = _madgwickFilter.roll;
          pitch = _madgwickFilter.pitch;
          yaw = _madgwickFilter.yaw;
        }
      }
      emit();
    }

    void updateFromMagnetometer(MagnetometerEvent event) {
      latestMag = event;
      if (mode == FusionMode.nineDoF && latestAccel != null && latestGyro != null) {
        final now = DateTime.now().millisecondsSinceEpoch / 1000;
        final dt = (now - lastTimestamp).clamp(0.0, 0.5);
        lastTimestamp = now;
        _madgwickFilter.update(
          latestGyro!.x,
          latestGyro!.y,
          latestGyro!.z,
          latestAccel!.x,
          latestAccel!.y,
          latestAccel!.z,
          event.x,
          event.y,
          event.z,
          dt,
        );
        roll = _madgwickFilter.roll;
        pitch = _madgwickFilter.pitch;
        yaw = _madgwickFilter.yaw;
      }
      emit();
    }

    void updateFromGps(Position position) {
      gpsData = GpsData(
        latitude: position.latitude,
        longitude: position.longitude,
        speedKmh: (position.speed * 3.6).clamp(0.0, 999.0),
        bearing: position.heading >= 0 ? position.heading : null,
      );
      if (mode == FusionMode.accelGps) {
        yaw = GpsHeadingValidator.isValid(gpsData.speedKmh) ? gpsData.bearing : null;
      }
      emit();
    }

    final gpsEnabled = await _gpsService.isLocationEnabled();
    if (!gpsEnabled) {
      yield FusionOutput(
        roll: 0,
        pitch: 0,
        yaw: null,
        mode: mode,
        hasGpsHeading: false,
        gpsStatusLabel: 'GPS désactivé',
      );
    }

    accelSub = _accelService.stream.listen(updateFromAccelerometer);
    gyroSub = _gyroService.stream.listen(updateFromGyroscope);
    magSub = _magService.stream.listen(updateFromMagnetometer);
    gpsSub = _gpsService.positionStream.listen(updateFromGps);

    yield FusionOutput(
      roll: 0,
      pitch: 0,
      yaw: null,
      mode: mode,
      hasGpsHeading: false,
      gpsStatusLabel: GpsHeadingValidator.statusLabel(gpsData.speedKmh),
    );

    yield* controller.stream;
  }
}
