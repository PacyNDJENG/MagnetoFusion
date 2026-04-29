// lib/data/services/accelerometer_service.dart

import 'package:sensors_plus/sensors_plus.dart';

/// AccelerometerService exposes the physical accelerometer stream.
class AccelerometerService {
  Stream<AccelerometerEvent> get stream => accelerometerEventStream();
}
