// lib/domain/entities/gps_data.dart

/// GpsData holds coordinates, speed and bearing information.
class GpsData {
  final double latitude;
  final double longitude;
  final double speedKmh;
  final double? bearing;

  const GpsData({
    required this.latitude,
    required this.longitude,
    required this.speedKmh,
    required this.bearing,
  });
}
