// lib/data/services/gyroscope_service.dart

import 'package:sensors_plus/sensors_plus.dart';

/// GyroscopeService exposes the physical gyroscope stream.
class GyroscopeService {
  Stream<GyroscopeEvent> get stream => gyroscopeEventStream();
}
