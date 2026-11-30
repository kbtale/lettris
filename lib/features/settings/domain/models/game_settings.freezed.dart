// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GameSettings {

 int get minWordLength; bool get allowHorizontalWords; bool get allowVerticalWords; bool get showGhostPiece; bool get showAnimations; bool get soundEnabled; bool get hapticsEnabled; bool get showTouchControls; RotationDirection get rotationDirection; double get touchSensitivity; Map<String, String> get customControls; String get language;
/// Create a copy of GameSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameSettingsCopyWith<GameSettings> get copyWith => _$GameSettingsCopyWithImpl<GameSettings>(this as GameSettings, _$identity);

  /// Serializes this GameSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GameSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameSettings&&(identical(other.minWordLength, _this.minWordLength) || other.minWordLength == _this.minWordLength)&&(identical(other.allowHorizontalWords, _this.allowHorizontalWords) || other.allowHorizontalWords == _this.allowHorizontalWords)&&(identical(other.allowVerticalWords, _this.allowVerticalWords) || other.allowVerticalWords == _this.allowVerticalWords)&&(identical(other.showGhostPiece, _this.showGhostPiece) || other.showGhostPiece == _this.showGhostPiece)&&(identical(other.showAnimations, _this.showAnimations) || other.showAnimations == _this.showAnimations)&&(identical(other.soundEnabled, _this.soundEnabled) || other.soundEnabled == _this.soundEnabled)&&(identical(other.hapticsEnabled, _this.hapticsEnabled) || other.hapticsEnabled == _this.hapticsEnabled)&&(identical(other.showTouchControls, _this.showTouchControls) || other.showTouchControls == _this.showTouchControls)&&(identical(other.rotationDirection, _this.rotationDirection) || other.rotationDirection == _this.rotationDirection)&&(identical(other.touchSensitivity, _this.touchSensitivity) || other.touchSensitivity == _this.touchSensitivity)&&const DeepCollectionEquality().equals(other.customControls, _this.customControls)&&(identical(other.language, _this.language) || other.language == _this.language));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GameSettings;
  return Object.hash(runtimeType,_this.minWordLength,_this.allowHorizontalWords,_this.allowVerticalWords,_this.showGhostPiece,_this.showAnimations,_this.soundEnabled,_this.hapticsEnabled,_this.showTouchControls,_this.rotationDirection,_this.touchSensitivity,const DeepCollectionEquality().hash(_this.customControls),_this.language);
}

@override
String toString() {
  final _this = this as GameSettings;
  return 'GameSettings(minWordLength: ${_this.minWordLength}, allowHorizontalWords: ${_this.allowHorizontalWords}, allowVerticalWords: ${_this.allowVerticalWords}, showGhostPiece: ${_this.showGhostPiece}, showAnimations: ${_this.showAnimations}, soundEnabled: ${_this.soundEnabled}, hapticsEnabled: ${_this.hapticsEnabled}, showTouchControls: ${_this.showTouchControls}, rotationDirection: ${_this.rotationDirection}, touchSensitivity: ${_this.touchSensitivity}, customControls: ${_this.customControls}, language: ${_this.language})';
}


}

/// @nodoc
abstract mixin class $GameSettingsCopyWith<$Res>  {
  factory $GameSettingsCopyWith(GameSettings value, $Res Function(GameSettings) _then) = _$GameSettingsCopyWithImpl;
@useResult
$Res call({
 int minWordLength, bool allowHorizontalWords, bool allowVerticalWords, bool showGhostPiece, bool showAnimations, bool soundEnabled, bool hapticsEnabled, bool showTouchControls, RotationDirection rotationDirection, double touchSensitivity, Map<String, String> customControls, String language
});




}
/// @nodoc
class _$GameSettingsCopyWithImpl<$Res>
    implements $GameSettingsCopyWith<$Res> {
  _$GameSettingsCopyWithImpl(this._self, this._then);

  final GameSettings _self;
  final $Res Function(GameSettings) _then;

/// Create a copy of GameSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minWordLength = null,Object? allowHorizontalWords = null,Object? allowVerticalWords = null,Object? showGhostPiece = null,Object? showAnimations = null,Object? soundEnabled = null,Object? hapticsEnabled = null,Object? showTouchControls = null,Object? rotationDirection = null,Object? touchSensitivity = null,Object? customControls = null,Object? language = null,}) {
  return _then(GameSettings(
minWordLength: null == minWordLength ? _self.minWordLength : minWordLength // ignore: cast_nullable_to_non_nullable
as int,allowHorizontalWords: null == allowHorizontalWords ? _self.allowHorizontalWords : allowHorizontalWords // ignore: cast_nullable_to_non_nullable
as bool,allowVerticalWords: null == allowVerticalWords ? _self.allowVerticalWords : allowVerticalWords // ignore: cast_nullable_to_non_nullable
as bool,showGhostPiece: null == showGhostPiece ? _self.showGhostPiece : showGhostPiece // ignore: cast_nullable_to_non_nullable
as bool,showAnimations: null == showAnimations ? _self.showAnimations : showAnimations // ignore: cast_nullable_to_non_nullable
as bool,soundEnabled: null == soundEnabled ? _self.soundEnabled : soundEnabled // ignore: cast_nullable_to_non_nullable
as bool,hapticsEnabled: null == hapticsEnabled ? _self.hapticsEnabled : hapticsEnabled // ignore: cast_nullable_to_non_nullable
as bool,showTouchControls: null == showTouchControls ? _self.showTouchControls : showTouchControls // ignore: cast_nullable_to_non_nullable
as bool,rotationDirection: null == rotationDirection ? _self.rotationDirection : rotationDirection // ignore: cast_nullable_to_non_nullable
as RotationDirection,touchSensitivity: null == touchSensitivity ? _self.touchSensitivity : touchSensitivity // ignore: cast_nullable_to_non_nullable
as double,customControls: null == customControls ? _self.customControls : customControls // ignore: cast_nullable_to_non_nullable
as Map<String, String>,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GameSettings].
extension GameSettingsPatterns on GameSettings {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameSettings() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameSettings value)  $default,){
final _that = this;
switch (_that) {
case _GameSettings():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameSettings value)?  $default,){
final _that = this;
switch (_that) {
case _GameSettings() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int minWordLength,  bool allowHorizontalWords,  bool allowVerticalWords,  bool showGhostPiece,  bool showAnimations,  bool soundEnabled,  bool hapticsEnabled,  bool showTouchControls,  RotationDirection rotationDirection,  double touchSensitivity,  Map<String, String> customControls,  String language)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameSettings() when $default != null:
return $default(_that.minWordLength,_that.allowHorizontalWords,_that.allowVerticalWords,_that.showGhostPiece,_that.showAnimations,_that.soundEnabled,_that.hapticsEnabled,_that.showTouchControls,_that.rotationDirection,_that.touchSensitivity,_that.customControls,_that.language);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int minWordLength,  bool allowHorizontalWords,  bool allowVerticalWords,  bool showGhostPiece,  bool showAnimations,  bool soundEnabled,  bool hapticsEnabled,  bool showTouchControls,  RotationDirection rotationDirection,  double touchSensitivity,  Map<String, String> customControls,  String language)  $default,) {final _that = this;
switch (_that) {
case _GameSettings():
return $default(_that.minWordLength,_that.allowHorizontalWords,_that.allowVerticalWords,_that.showGhostPiece,_that.showAnimations,_that.soundEnabled,_that.hapticsEnabled,_that.showTouchControls,_that.rotationDirection,_that.touchSensitivity,_that.customControls,_that.language);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int minWordLength,  bool allowHorizontalWords,  bool allowVerticalWords,  bool showGhostPiece,  bool showAnimations,  bool soundEnabled,  bool hapticsEnabled,  bool showTouchControls,  RotationDirection rotationDirection,  double touchSensitivity,  Map<String, String> customControls,  String language)?  $default,) {final _that = this;
switch (_that) {
case _GameSettings() when $default != null:
return $default(_that.minWordLength,_that.allowHorizontalWords,_that.allowVerticalWords,_that.showGhostPiece,_that.showAnimations,_that.soundEnabled,_that.hapticsEnabled,_that.showTouchControls,_that.rotationDirection,_that.touchSensitivity,_that.customControls,_that.language);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GameSettings implements GameSettings {
  const _GameSettings({this.minWordLength = 3, this.allowHorizontalWords = true, this.allowVerticalWords = true, this.showGhostPiece = true, this.showAnimations = true, this.soundEnabled = true, this.hapticsEnabled = true, this.showTouchControls = true, this.rotationDirection = RotationDirection.clockwise, this.touchSensitivity = 0.6,  Map<String, String> customControls = const <String, String>{}, this.language = 'en'}): _customControls = customControls;
  factory _GameSettings.fromJson(Map<String, dynamic> json) => _$GameSettingsFromJson(json);

@override@JsonKey() final  int minWordLength;
@override@JsonKey() final  bool allowHorizontalWords;
@override@JsonKey() final  bool allowVerticalWords;
@override@JsonKey() final  bool showGhostPiece;
@override@JsonKey() final  bool showAnimations;
@override@JsonKey() final  bool soundEnabled;
@override@JsonKey() final  bool hapticsEnabled;
@override@JsonKey() final  bool showTouchControls;
@override@JsonKey() final  RotationDirection rotationDirection;
@override@JsonKey() final  double touchSensitivity;
 final  Map<String, String> _customControls;
@override@JsonKey() Map<String, String> get customControls {
  if (_customControls is EqualUnmodifiableMapView) return _customControls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_customControls);
}

@override@JsonKey() final  String language;

/// Create a copy of GameSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameSettingsCopyWith<_GameSettings> get copyWith => __$GameSettingsCopyWithImpl<_GameSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GameSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameSettings&&(identical(other.minWordLength, minWordLength) || other.minWordLength == minWordLength)&&(identical(other.allowHorizontalWords, allowHorizontalWords) || other.allowHorizontalWords == allowHorizontalWords)&&(identical(other.allowVerticalWords, allowVerticalWords) || other.allowVerticalWords == allowVerticalWords)&&(identical(other.showGhostPiece, showGhostPiece) || other.showGhostPiece == showGhostPiece)&&(identical(other.showAnimations, showAnimations) || other.showAnimations == showAnimations)&&(identical(other.soundEnabled, soundEnabled) || other.soundEnabled == soundEnabled)&&(identical(other.hapticsEnabled, hapticsEnabled) || other.hapticsEnabled == hapticsEnabled)&&(identical(other.showTouchControls, showTouchControls) || other.showTouchControls == showTouchControls)&&(identical(other.rotationDirection, rotationDirection) || other.rotationDirection == rotationDirection)&&(identical(other.touchSensitivity, touchSensitivity) || other.touchSensitivity == touchSensitivity)&&const DeepCollectionEquality().equals(other.customControls, _customControls)&&(identical(other.language, language) || other.language == language));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,minWordLength,allowHorizontalWords,allowVerticalWords,showGhostPiece,showAnimations,soundEnabled,hapticsEnabled,showTouchControls,rotationDirection,touchSensitivity,const DeepCollectionEquality().hash(_customControls),language);
}

@override
String toString() {
    return 'GameSettings(minWordLength: $minWordLength, allowHorizontalWords: $allowHorizontalWords, allowVerticalWords: $allowVerticalWords, showGhostPiece: $showGhostPiece, showAnimations: $showAnimations, soundEnabled: $soundEnabled, hapticsEnabled: $hapticsEnabled, showTouchControls: $showTouchControls, rotationDirection: $rotationDirection, touchSensitivity: $touchSensitivity, customControls: $customControls, language: $language)';
}


}

/// @nodoc
abstract mixin class _$GameSettingsCopyWith<$Res> implements $GameSettingsCopyWith<$Res> {
  factory _$GameSettingsCopyWith(_GameSettings value, $Res Function(_GameSettings) _then) = __$GameSettingsCopyWithImpl;
@override @useResult
$Res call({
 int minWordLength, bool allowHorizontalWords, bool allowVerticalWords, bool showGhostPiece, bool showAnimations, bool soundEnabled, bool hapticsEnabled, bool showTouchControls, RotationDirection rotationDirection, double touchSensitivity, Map<String, String> customControls, String language
});




}
/// @nodoc
class __$GameSettingsCopyWithImpl<$Res>
    implements _$GameSettingsCopyWith<$Res> {
  __$GameSettingsCopyWithImpl(this._self, this._then);

  final _GameSettings _self;
  final $Res Function(_GameSettings) _then;

/// Create a copy of GameSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minWordLength = null,Object? allowHorizontalWords = null,Object? allowVerticalWords = null,Object? showGhostPiece = null,Object? showAnimations = null,Object? soundEnabled = null,Object? hapticsEnabled = null,Object? showTouchControls = null,Object? rotationDirection = null,Object? touchSensitivity = null,Object? customControls = null,Object? language = null,}) {
  return _then(_GameSettings(
minWordLength: null == minWordLength ? _self.minWordLength : minWordLength // ignore: cast_nullable_to_non_nullable
as int,allowHorizontalWords: null == allowHorizontalWords ? _self.allowHorizontalWords : allowHorizontalWords // ignore: cast_nullable_to_non_nullable
as bool,allowVerticalWords: null == allowVerticalWords ? _self.allowVerticalWords : allowVerticalWords // ignore: cast_nullable_to_non_nullable
as bool,showGhostPiece: null == showGhostPiece ? _self.showGhostPiece : showGhostPiece // ignore: cast_nullable_to_non_nullable
as bool,showAnimations: null == showAnimations ? _self.showAnimations : showAnimations // ignore: cast_nullable_to_non_nullable
as bool,soundEnabled: null == soundEnabled ? _self.soundEnabled : soundEnabled // ignore: cast_nullable_to_non_nullable
as bool,hapticsEnabled: null == hapticsEnabled ? _self.hapticsEnabled : hapticsEnabled // ignore: cast_nullable_to_non_nullable
as bool,showTouchControls: null == showTouchControls ? _self.showTouchControls : showTouchControls // ignore: cast_nullable_to_non_nullable
as bool,rotationDirection: null == rotationDirection ? _self.rotationDirection : rotationDirection // ignore: cast_nullable_to_non_nullable
as RotationDirection,touchSensitivity: null == touchSensitivity ? _self.touchSensitivity : touchSensitivity // ignore: cast_nullable_to_non_nullable
as double,customControls: null == customControls ? _self._customControls : customControls // ignore: cast_nullable_to_non_nullable
as Map<String, String>,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
