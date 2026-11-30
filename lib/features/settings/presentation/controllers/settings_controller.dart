import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/game_settings.dart';

final settingsControllerProvider = NotifierProvider<SettingsController, GameSettings>(SettingsController.new);

class SettingsController extends Notifier<GameSettings> {
  static const storageKey = 'game_settings';

  bool _changedBeforeLoad = false;

  @override
  GameSettings build() {
    _load();
    return const GameSettings();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(storageKey);
    if (raw == null || _changedBeforeLoad || !ref.mounted) return;
    try {
      state = GameSettings.fromJson(Map<String, dynamic>.from(jsonDecode(raw) as Map));
    } on Object {
      await prefs.remove(storageKey);
    }
  }

  Future<void> update(GameSettings Function(GameSettings current) change) async {
    _changedBeforeLoad = true;
    state = change(state);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(storageKey, jsonEncode(state.toJson()));
  }

  Future<void> setControl(String action, String keyLabel) {
    return update((s) => s.copyWith(customControls: {...s.customControls, action: keyLabel}));
  }

  Future<void> resetControls() => update((s) => s.copyWith(customControls: const {}));
}
