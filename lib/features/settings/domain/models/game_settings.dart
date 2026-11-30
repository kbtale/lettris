import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_settings.freezed.dart';
part 'game_settings.g.dart';

enum RotationDirection { clockwise, counterClockwise }

@freezed
abstract class GameSettings with _$GameSettings {
  const factory GameSettings({
    @Default(3) int minWordLength,
    @Default(true) bool allowHorizontalWords,
    @Default(true) bool allowVerticalWords,
    @Default(true) bool showGhostPiece,
    @Default(true) bool showAnimations,
    @Default(true) bool soundEnabled,
    @Default(true) bool hapticsEnabled,
    @Default(true) bool showTouchControls,
    @Default(RotationDirection.clockwise) RotationDirection rotationDirection,
    @Default(0.6) double touchSensitivity,
    @Default(<String, String>{}) Map<String, String> customControls,
    @Default('en') String language,
  }) = _GameSettings;

  factory GameSettings.fromJson(Map<String, dynamic> json) => _$GameSettingsFromJson(json);
}
