// lib/core/utils/gps_heading_validator.dart

class GpsHeadingValidator {
  static const double minSpeedKmh = 1.5;

  static bool isValid(double speedKmh) => speedKmh >= minSpeedKmh;

  static String statusLabel(double speedKmh) {
    if (speedKmh < minSpeedKmh) return 'Immobile — cap indisponible';
    if (speedKmh < 5.0) return 'Cap approximatif';
    return 'Cap GPS valide';
  }
}
