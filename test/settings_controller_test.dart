import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lettris/features/settings/domain/models/game_settings.dart';
import 'package:lettris/features/settings/presentation/controllers/settings_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('updating before load completes does not throw and persists', () async {
    SharedPreferences.setMockInitialValues({});
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = container.read(settingsControllerProvider.notifier);
    controller.update((s) => s.copyWith(showGhostPiece: false));
    await Future.delayed(const Duration(milliseconds: 20));
    expect(container.read(settingsControllerProvider).showGhostPiece, false);
    final prefs = await SharedPreferences.getInstance();
    final saved = GameSettings.fromJson(jsonDecode(prefs.getString(SettingsController.storageKey)!));
    expect(saved.showGhostPiece, false);
  });

  test('loads saved settings', () async {
    SharedPreferences.setMockInitialValues({
      SettingsController.storageKey: jsonEncode(
        const GameSettings(minWordLength: 4, allowVerticalWords: false, soundEnabled: false).toJson(),
      ),
    });
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(settingsControllerProvider);
    await Future.delayed(const Duration(milliseconds: 20));
    final settings = container.read(settingsControllerProvider);
    expect(settings.minWordLength, 4);
    expect(settings.allowVerticalWords, false);
    expect(settings.soundEnabled, false);
    expect(settings.showAnimations, true);
  });

  test('ignores corrupt stored settings', () async {
    SharedPreferences.setMockInitialValues({SettingsController.storageKey: '{not json'});
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(settingsControllerProvider);
    await Future.delayed(const Duration(milliseconds: 20));
    expect(container.read(settingsControllerProvider), const GameSettings());
  });
}
