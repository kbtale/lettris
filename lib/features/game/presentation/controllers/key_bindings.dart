import 'package:flutter/services.dart';

enum GameAction { moveLeft, moveRight, softDrop, hardDrop, rotateCw, rotateCcw, hold, pause, restart, mute }

class KeyBindings {
  static final Map<GameAction, List<LogicalKeyboardKey>> defaults = {
    GameAction.moveLeft: [LogicalKeyboardKey.arrowLeft, LogicalKeyboardKey.keyA],
    GameAction.moveRight: [LogicalKeyboardKey.arrowRight, LogicalKeyboardKey.keyD],
    GameAction.softDrop: [LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.keyS],
    GameAction.hardDrop: [LogicalKeyboardKey.space],
    GameAction.rotateCw: [LogicalKeyboardKey.arrowUp, LogicalKeyboardKey.keyX, LogicalKeyboardKey.keyW],
    GameAction.rotateCcw: [LogicalKeyboardKey.keyZ],
    GameAction.hold: [LogicalKeyboardKey.keyC, LogicalKeyboardKey.shiftLeft, LogicalKeyboardKey.shiftRight],
    GameAction.pause: [LogicalKeyboardKey.keyP, LogicalKeyboardKey.escape],
    GameAction.restart: [LogicalKeyboardKey.keyR],
    GameAction.mute: [LogicalKeyboardKey.keyM],
  };

  static List<LogicalKeyboardKey> keysFor(GameAction action, Map<String, String> custom) {
    final id = int.tryParse(custom[action.name] ?? '');
    final key = id == null ? null : LogicalKeyboardKey.findKeyByKeyId(id);
    return key == null ? defaults[action]! : [key];
  }

  static GameAction? actionFor(LogicalKeyboardKey key, Map<String, String> custom) {
    for (final action in GameAction.values) {
      if (keysFor(action, custom).contains(key)) return action;
    }
    return null;
  }

  static String label(LogicalKeyboardKey key) {
    if (key == LogicalKeyboardKey.space) return 'Space';
    if (key == LogicalKeyboardKey.escape) return 'Esc';
    if (key == LogicalKeyboardKey.shiftLeft || key == LogicalKeyboardKey.shiftRight) return 'Shift';
    if (key == LogicalKeyboardKey.arrowLeft) return '\u2190';
    if (key == LogicalKeyboardKey.arrowRight) return '\u2192';
    if (key == LogicalKeyboardKey.arrowUp) return '\u2191';
    if (key == LogicalKeyboardKey.arrowDown) return '\u2193';
    final text = key.keyLabel;
    return text.isEmpty ? key.debugName ?? '?' : text;
  }

  static String describe(GameAction action, Map<String, String> custom) {
    final labels = <String>{for (final key in keysFor(action, custom)) label(key)};
    return labels.join(' / ');
  }
}
