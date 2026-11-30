// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameSettings _$GameSettingsFromJson(Map<String, dynamic> json) =>
    _GameSettings(
      minWordLength: (json['minWordLength'] as num?)?.toInt() ?? 3,
      allowHorizontalWords: json['allowHorizontalWords'] as bool? ?? true,
      allowVerticalWords: json['allowVerticalWords'] as bool? ?? true,
      showGhostPiece: json['showGhostPiece'] as bool? ?? true,
      showAnimations: json['showAnimations'] as bool? ?? true,
      soundEnabled: json['soundEnabled'] as bool? ?? true,
      hapticsEnabled: json['hapticsEnabled'] as bool? ?? true,
      showTouchControls: json['showTouchControls'] as bool? ?? true,
      rotationDirection:
          $enumDecodeNullable(
            _$RotationDirectionEnumMap,
            json['rotationDirection'],
          ) ??
          RotationDirection.clockwise,
      touchSensitivity: (json['touchSensitivity'] as num?)?.toDouble() ?? 0.6,
      customControls:
          (json['customControls'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const <String, String>{},
      language: json['language'] as String? ?? 'en',
    );

Map<String, dynamic> _$GameSettingsToJson(
  _GameSettings instance,
) => <String, dynamic>{
  'minWordLength': instance.minWordLength,
  'allowHorizontalWords': instance.allowHorizontalWords,
  'allowVerticalWords': instance.allowVerticalWords,
  'showGhostPiece': instance.showGhostPiece,
  'showAnimations': instance.showAnimations,
  'soundEnabled': instance.soundEnabled,
  'hapticsEnabled': instance.hapticsEnabled,
  'showTouchControls': instance.showTouchControls,
  'rotationDirection': _$RotationDirectionEnumMap[instance.rotationDirection]!,
  'touchSensitivity': instance.touchSensitivity,
  'customControls': instance.customControls,
  'language': instance.language,
};

const _$RotationDirectionEnumMap = {
  RotationDirection.clockwise: 'clockwise',
  RotationDirection.counterClockwise: 'counterClockwise',
};
