// lib/data/services/magnetometer_service.dart

import 'package:sensors_plus/sensors_plus.dart';

/// MagnetometerService exposes the physical magnetometer stream.
class MagnetometerService {
  Stream<MagnetometerEvent> get stream => magnetometerEventStream();
}
