// lib/data/services/gps_service.dart

import 'dart:async';

import 'package:geolocator/geolocator.dart';

/// GpsService exposes GPS position, speed and bearing updates.
class GpsService {
  Future<bool> requestPermission() async {
    final permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      final requested = await Geolocator.requestPermission();
      return requested == LocationPermission.always || requested == LocationPermission.whileInUse;
    }
    return permission == LocationPermission.always || permission == LocationPermission.whileInUse;
  }

  Future<bool> isLocationEnabled() => Geolocator.isLocationServiceEnabled();

  Stream<Position> get positionStream {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 1,
      ),
    );
  }
}
