// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'piece.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Piece {

 List<List<bool>> get shape; int get x; int get y; int get rotationState; TetrominoType get type; List<List<String>> get letters;
/// Create a copy of Piece
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PieceCopyWith<Piece> get copyWith => _$PieceCopyWithImpl<Piece>(this as Piece, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Piece;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Piece&&const DeepCollectionEquality().equals(other.shape, _this.shape)&&(identical(other.x, _this.x) || other.x == _this.x)&&(identical(other.y, _this.y) || other.y == _this.y)&&(identical(other.rotationState, _this.rotationState) || other.rotationState == _this.rotationState)&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.letters, _this.letters));
}


@override
int get hashCode {
  final _this = this as Piece;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.shape),_this.x,_this.y,_this.rotationState,_this.type,const DeepCollectionEquality().hash(_this.letters));
}

@override
String toString() {
  final _this = this as Piece;
  return 'Piece(shape: ${_this.shape}, x: ${_this.x}, y: ${_this.y}, rotationState: ${_this.rotationState}, type: ${_this.type}, letters: ${_this.letters})';
}


}

/// @nodoc
abstract mixin class $PieceCopyWith<$Res>  {
  factory $PieceCopyWith(Piece value, $Res Function(Piece) _then) = _$PieceCopyWithImpl;
@useResult
$Res call({
 List<List<bool>> shape, int x, int y, int rotationState, TetrominoType type, List<List<String>> letters
});




}
/// @nodoc
class _$PieceCopyWithImpl<$Res>
    implements $PieceCopyWith<$Res> {
  _$PieceCopyWithImpl(this._self, this._then);

  final Piece _self;
  final $Res Function(Piece) _then;

/// Create a copy of Piece
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shape = null,Object? x = null,Object? y = null,Object? rotationState = null,Object? type = null,Object? letters = null,}) {
  return _then(Piece(
shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as List<List<bool>>,x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as int,y: null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as int,rotationState: null == rotationState ? _self.rotationState : rotationState // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TetrominoType,letters: null == letters ? _self.letters : letters // ignore: cast_nullable_to_non_nullable
as List<List<String>>,
  ));
}

}


/// Adds pattern-matching-related methods to [Piece].
extension PiecePatterns on Piece {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Piece value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Piece() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Piece value)  $default,){
final _that = this;
switch (_that) {
case _Piece():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Piece value)?  $default,){
final _that = this;
switch (_that) {
case _Piece() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<List<bool>> shape,  int x,  int y,  int rotationState,  TetrominoType type,  List<List<String>> letters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Piece() when $default != null:
return $default(_that.shape,_that.x,_that.y,_that.rotationState,_that.type,_that.letters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<List<bool>> shape,  int x,  int y,  int rotationState,  TetrominoType type,  List<List<String>> letters)  $default,) {final _that = this;
switch (_that) {
case _Piece():
return $default(_that.shape,_that.x,_that.y,_that.rotationState,_that.type,_that.letters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<List<bool>> shape,  int x,  int y,  int rotationState,  TetrominoType type,  List<List<String>> letters)?  $default,) {final _that = this;
switch (_that) {
case _Piece() when $default != null:
return $default(_that.shape,_that.x,_that.y,_that.rotationState,_that.type,_that.letters);case _:
  return null;

}
}

}

/// @nodoc


class _Piece extends Piece {
  const _Piece({required  List<List<bool>> shape, required this.x, required this.y, required this.rotationState, required this.type, required  List<List<String>> letters}): _shape = shape,_letters = letters,super._();
  

 final  List<List<bool>> _shape;
@override List<List<bool>> get shape {
  if (_shape is EqualUnmodifiableListView) return _shape;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shape);
}

@override final  int x;
@override final  int y;
@override final  int rotationState;
@override final  TetrominoType type;
 final  List<List<String>> _letters;
@override List<List<String>> get letters {
  if (_letters is EqualUnmodifiableListView) return _letters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_letters);
}


/// Create a copy of Piece
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PieceCopyWith<_Piece> get copyWith => __$PieceCopyWithImpl<_Piece>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Piece&&const DeepCollectionEquality().equals(other.shape, _shape)&&(identical(other.x, x) || other.x == x)&&(identical(other.y, y) || other.y == y)&&(identical(other.rotationState, rotationState) || other.rotationState == rotationState)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.letters, _letters));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_shape),x,y,rotationState,type,const DeepCollectionEquality().hash(_letters));
}

@override
String toString() {
    return 'Piece(shape: $shape, x: $x, y: $y, rotationState: $rotationState, type: $type, letters: $letters)';
}


}

/// @nodoc
abstract mixin class _$PieceCopyWith<$Res> implements $PieceCopyWith<$Res> {
  factory _$PieceCopyWith(_Piece value, $Res Function(_Piece) _then) = __$PieceCopyWithImpl;
@override @useResult
$Res call({
 List<List<bool>> shape, int x, int y, int rotationState, TetrominoType type, List<List<String>> letters
});




}
/// @nodoc
class __$PieceCopyWithImpl<$Res>
    implements _$PieceCopyWith<$Res> {
  __$PieceCopyWithImpl(this._self, this._then);

  final _Piece _self;
  final $Res Function(_Piece) _then;

/// Create a copy of Piece
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shape = null,Object? x = null,Object? y = null,Object? rotationState = null,Object? type = null,Object? letters = null,}) {
  return _then(_Piece(
shape: null == shape ? _self._shape : shape // ignore: cast_nullable_to_non_nullable
as List<List<bool>>,x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as int,y: null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as int,rotationState: null == rotationState ? _self.rotationState : rotationState // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TetrominoType,letters: null == letters ? _self._letters : letters // ignore: cast_nullable_to_non_nullable
as List<List<String>>,
  ));
}


}

// dart format on
