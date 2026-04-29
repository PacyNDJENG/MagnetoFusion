// lib/presentation/providers/settings_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';

enum InterfaceMode {
  beginner,
  expert,
}

class SettingsState {
  final InterfaceMode interfaceMode;
  final bool paused;

  const SettingsState({
    this.interfaceMode = InterfaceMode.beginner,
    this.paused = false,
  });

  SettingsState copyWith({InterfaceMode? interfaceMode, bool? paused}) {
    return SettingsState(
      interfaceMode: interfaceMode ?? this.interfaceMode,
      paused: paused ?? this.paused,
    );
  }
}

class SettingsNotifier extends StateNotifier<SettingsState> {
  SettingsNotifier() : super(const SettingsState());

  void toggleMode() {
    state = state.copyWith(
      interfaceMode: state.interfaceMode == InterfaceMode.beginner
          ? InterfaceMode.expert
          : InterfaceMode.beginner,
    );
  }

  void togglePause() {
    state = state.copyWith(paused: !state.paused);
  }

  void reset() {
    state = const SettingsState();
  }
}

final settingsProvider = StateNotifierProvider<SettingsNotifier, SettingsState>((ref) {
  return SettingsNotifier();
});
