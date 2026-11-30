import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../settings/presentation/controllers/settings_controller.dart';

enum Sfx { rotate, hold, lock, clear, cascade, levelup, gameover }

final feedbackProvider = Provider<GameFeedback>((ref) {
  final feedback = GameFeedback(ref);
  ref.onDispose(feedback.dispose);
  return feedback;
});

class GameFeedback {
  GameFeedback(this._ref);

  final Ref _ref;
  final Map<Sfx, AudioPlayer> _players = {};
  bool _unavailable = false;

  bool get _sound => _ref.read(settingsControllerProvider).soundEnabled;
  bool get _haptics => _ref.read(settingsControllerProvider).hapticsEnabled;

  Future<void> play(Sfx sfx) async {
    if (!_sound || _unavailable) return;
    try {
      final player = _players.putIfAbsent(sfx, () => AudioPlayer()..setReleaseMode(ReleaseMode.stop));
      await player.stop();
      await player.play(AssetSource('sfx/${sfx.name}.wav'), volume: 0.55);
    } on Object {
      _unavailable = true;
    }
  }

  void rotate() => play(Sfx.rotate);

  void hold() => play(Sfx.hold);

  void lock() {
    play(Sfx.lock);
    if (_haptics) HapticFeedback.lightImpact();
  }

  void clear(int cascades) {
    play(cascades > 1 ? Sfx.cascade : Sfx.clear);
    if (_haptics) HapticFeedback.mediumImpact();
  }

  void levelUp() => play(Sfx.levelup);

  void gameOver() {
    play(Sfx.gameover);
    if (_haptics) HapticFeedback.heavyImpact();
  }

  void dispose() {
    for (final player in _players.values) {
      player.dispose();
    }
    _players.clear();
  }
}
