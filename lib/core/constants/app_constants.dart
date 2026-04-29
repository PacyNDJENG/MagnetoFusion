// lib/core/constants/app_constants.dart

class AppConstants {
  static const double minPadding = 16.0;
  static const double minCornerRadius = 16.0;
  static const double sensorPulseRadius = 6.0;
  static const double headingUnavailableOpacity = 0.60;
  static const double statusBarHeight = 58.0;
  static const Duration splashDelay = Duration(milliseconds: 1200);
  static const Duration sensorStreamTimeout = Duration(seconds: 2);
  static const double gpsHeadingSpeedKmh = 1.5;
}

class AppStrings {
  static const String appTitle = 'MagnetoFusion';
  static const String splashTitle = 'Détection capteurs en cours';
  static const String splashDescription = 'Validation automatique des capteurs physiques avant démarrage.';
  static const String onboardTitle1 = 'Fusion de capteurs IMU';
  static const String onboardText1 = 'L’application détecte automatiquement l’accéléromètre, le gyroscope et le magnétomètre.';
  static const String onboardTitle2 = 'Mode adapté au Samsung A07';
  static const String onboardText2 = 'Sur A07, le mode ACCEL+GPS fournit l’inclinaison et le cap GPS en mouvement.';
  static const String onboardTitle3 = 'Interface ergonomique';
  static const String onboardText3 = 'Visualisation claire des états capteurs, du mode actif et des valeurs en degrés.';
  static const String dashboardTitle = 'Tableau de bord';
  static const String calibrateTitle = 'Calibration guidée';
  static const String aboutTitle = 'À propos';
  static const String pause = 'Pause';
  static const String resume = 'Reprendre';
  static const String reset = 'Réinitialiser';
  static const String beginnerMode = 'Mode Débutant';
  static const String expertMode = 'Mode Expert';
  static const String gpsDisabled = 'GPS désactivé — activez la localisation.';
  static const String sensorError = 'Impossible de lire le capteur. Vérifiez l’autorisation.';
}
