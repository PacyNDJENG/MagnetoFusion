// lib/presentation/providers/sensor_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:magnetofusion/data/services/fusion_service.dart';
import 'package:magnetofusion/domain/entities/fusion_mode.dart';
import 'package:magnetofusion/domain/entities/fusion_output.dart';

final fusionServiceProvider = Provider<FusionService>((ref) {
  return FusionService();
});

final fusionModeProvider = FutureProvider<FusionMode>((ref) async {
  final service = ref.read(fusionServiceProvider);
  return service.detectMode();
});

final fusedDataProvider = StreamProvider<FusionOutput>((ref) {
  final service = ref.read(fusionServiceProvider);
  return service.fusionStream();
});
