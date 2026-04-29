// lib/domain/entities/sensor_state.dart

/// SensorState holds the availability of each physical sensor.
class SensorState {
  final bool hasAccelerometer;
  final bool hasGyroscope;
  final bool hasMagnetometer;

  const SensorState({
    required this.hasAccelerometer,
    required this.hasGyroscope,
    required this.hasMagnetometer,
  });
}
