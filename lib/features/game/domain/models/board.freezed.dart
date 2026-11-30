// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'board.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CellData {

 Color? get color; String? get letter;
/// Create a copy of CellData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CellDataCopyWith<CellData> get copyWith => _$CellDataCopyWithImpl<CellData>(this as CellData, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CellData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CellData&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.letter, _this.letter) || other.letter == _this.letter));
}


@override
int get hashCode {
  final _this = this as CellData;
  return Object.hash(runtimeType,_this.color,_this.letter);
}

@override
String toString() {
  final _this = this as CellData;
  return 'CellData(color: ${_this.color}, letter: ${_this.letter})';
}


}

/// @nodoc
abstract mixin class $CellDataCopyWith<$Res>  {
  factory $CellDataCopyWith(CellData value, $Res Function(CellData) _then) = _$CellDataCopyWithImpl;
@useResult
$Res call({
 Color? color, String? letter
});




}
/// @nodoc
class _$CellDataCopyWithImpl<$Res>
    implements $CellDataCopyWith<$Res> {
  _$CellDataCopyWithImpl(this._self, this._then);

  final CellData _self;
  final $Res Function(CellData) _then;

/// Create a copy of CellData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? color = freezed,Object? letter = freezed,}) {
  return _then(CellData(
color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as Color?,letter: freezed == letter ? _self.letter : letter // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CellData].
extension CellDataPatterns on CellData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CellData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CellData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CellData value)  $default,){
final _that = this;
switch (_that) {
case _CellData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CellData value)?  $default,){
final _that = this;
switch (_that) {
case _CellData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Color? color,  String? letter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CellData() when $default != null:
return $default(_that.color,_that.letter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Color? color,  String? letter)  $default,) {final _that = this;
switch (_that) {
case _CellData():
return $default(_that.color,_that.letter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Color? color,  String? letter)?  $default,) {final _that = this;
switch (_that) {
case _CellData() when $default != null:
return $default(_that.color,_that.letter);case _:
  return null;

}
}

}

/// @nodoc


class _CellData implements CellData {
  const _CellData({this.color, this.letter});
  

@override final  Color? color;
@override final  String? letter;

/// Create a copy of CellData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CellDataCopyWith<_CellData> get copyWith => __$CellDataCopyWithImpl<_CellData>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CellData&&(identical(other.color, color) || other.color == color)&&(identical(other.letter, letter) || other.letter == letter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,color,letter);
}

@override
String toString() {
    return 'CellData(color: $color, letter: $letter)';
}


}

/// @nodoc
abstract mixin class _$CellDataCopyWith<$Res> implements $CellDataCopyWith<$Res> {
  factory _$CellDataCopyWith(_CellData value, $Res Function(_CellData) _then) = __$CellDataCopyWithImpl;
@override @useResult
$Res call({
 Color? color, String? letter
});




}
/// @nodoc
class __$CellDataCopyWithImpl<$Res>
    implements _$CellDataCopyWith<$Res> {
  __$CellDataCopyWithImpl(this._self, this._then);

  final _CellData _self;
  final $Res Function(_CellData) _then;

/// Create a copy of CellData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? color = freezed,Object? letter = freezed,}) {
  return _then(_CellData(
color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as Color?,letter: freezed == letter ? _self.letter : letter // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$Board {

 Grid get grid; Piece? get currentPiece; Piece? get heldPiece; bool get isGameOver;
/// Create a copy of Board
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoardCopyWith<Board> get copyWith => _$BoardCopyWithImpl<Board>(this as Board, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Board;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Board&&const DeepCollectionEquality().equals(other.grid, _this.grid)&&(identical(other.currentPiece, _this.currentPiece) || other.currentPiece == _this.currentPiece)&&(identical(other.heldPiece, _this.heldPiece) || other.heldPiece == _this.heldPiece)&&(identical(other.isGameOver, _this.isGameOver) || other.isGameOver == _this.isGameOver));
}


@override
int get hashCode {
  final _this = this as Board;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.grid),_this.currentPiece,_this.heldPiece,_this.isGameOver);
}

@override
String toString() {
  final _this = this as Board;
  return 'Board(grid: ${_this.grid}, currentPiece: ${_this.currentPiece}, heldPiece: ${_this.heldPiece}, isGameOver: ${_this.isGameOver})';
}


}

/// @nodoc
abstract mixin class $BoardCopyWith<$Res>  {
  factory $BoardCopyWith(Board value, $Res Function(Board) _then) = _$BoardCopyWithImpl;
@useResult
$Res call({
 Grid grid, Piece? currentPiece, Piece? heldPiece, bool isGameOver
});


$PieceCopyWith<$Res>? get currentPiece;$PieceCopyWith<$Res>? get heldPiece;

}
/// @nodoc
class _$BoardCopyWithImpl<$Res>
    implements $BoardCopyWith<$Res> {
  _$BoardCopyWithImpl(this._self, this._then);

  final Board _self;
  final $Res Function(Board) _then;

/// Create a copy of Board
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? grid = null,Object? currentPiece = freezed,Object? heldPiece = freezed,Object? isGameOver = null,}) {
  return _then(Board(
grid: null == grid ? _self.grid : grid // ignore: cast_nullable_to_non_nullable
as Grid,currentPiece: freezed == currentPiece ? _self.currentPiece : currentPiece // ignore: cast_nullable_to_non_nullable
as Piece?,heldPiece: freezed == heldPiece ? _self.heldPiece : heldPiece // ignore: cast_nullable_to_non_nullable
as Piece?,isGameOver: null == isGameOver ? _self.isGameOver : isGameOver // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Board
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PieceCopyWith<$Res>? get currentPiece {
    if (_self.currentPiece == null) {
    return null;
  }

  return $PieceCopyWith<$Res>(_self.currentPiece!, (value) {
    return _then(_self.copyWith(currentPiece: value));
  });
}/// Create a copy of Board
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PieceCopyWith<$Res>? get heldPiece {
    if (_self.heldPiece == null) {
    return null;
  }

  return $PieceCopyWith<$Res>(_self.heldPiece!, (value) {
    return _then(_self.copyWith(heldPiece: value));
  });
}
}


/// Adds pattern-matching-related methods to [Board].
extension BoardPatterns on Board {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Board value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Board() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Board value)  $default,){
final _that = this;
switch (_that) {
case _Board():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Board value)?  $default,){
final _that = this;
switch (_that) {
case _Board() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Grid grid,  Piece? currentPiece,  Piece? heldPiece,  bool isGameOver)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Board() when $default != null:
return $default(_that.grid,_that.currentPiece,_that.heldPiece,_that.isGameOver);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Grid grid,  Piece? currentPiece,  Piece? heldPiece,  bool isGameOver)  $default,) {final _that = this;
switch (_that) {
case _Board():
return $default(_that.grid,_that.currentPiece,_that.heldPiece,_that.isGameOver);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Grid grid,  Piece? currentPiece,  Piece? heldPiece,  bool isGameOver)?  $default,) {final _that = this;
switch (_that) {
case _Board() when $default != null:
return $default(_that.grid,_that.currentPiece,_that.heldPiece,_that.isGameOver);case _:
  return null;

}
}

}

/// @nodoc


class _Board extends Board {
  const _Board({required  Grid grid, this.currentPiece, this.heldPiece, this.isGameOver = false}): _grid = grid,super._();
  

 final  Grid _grid;
@override Grid get grid {
  if (_grid is EqualUnmodifiableListView) return _grid;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_grid);
}

@override final  Piece? currentPiece;
@override final  Piece? heldPiece;
@override@JsonKey() final  bool isGameOver;

/// Create a copy of Board
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BoardCopyWith<_Board> get copyWith => __$BoardCopyWithImpl<_Board>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Board&&const DeepCollectionEquality().equals(other.grid, _grid)&&(identical(other.currentPiece, currentPiece) || other.currentPiece == currentPiece)&&(identical(other.heldPiece, heldPiece) || other.heldPiece == heldPiece)&&(identical(other.isGameOver, isGameOver) || other.isGameOver == isGameOver));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_grid),currentPiece,heldPiece,isGameOver);
}

@override
String toString() {
    return 'Board(grid: $grid, currentPiece: $currentPiece, heldPiece: $heldPiece, isGameOver: $isGameOver)';
}


}

/// @nodoc
abstract mixin class _$BoardCopyWith<$Res> implements $BoardCopyWith<$Res> {
  factory _$BoardCopyWith(_Board value, $Res Function(_Board) _then) = __$BoardCopyWithImpl;
@override @useResult
$Res call({
 Grid grid, Piece? currentPiece, Piece? heldPiece, bool isGameOver
});


@override $PieceCopyWith<$Res>? get currentPiece;@override $PieceCopyWith<$Res>? get heldPiece;

}
/// @nodoc
class __$BoardCopyWithImpl<$Res>
    implements _$BoardCopyWith<$Res> {
  __$BoardCopyWithImpl(this._self, this._then);

  final _Board _self;
  final $Res Function(_Board) _then;

/// Create a copy of Board
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? grid = null,Object? currentPiece = freezed,Object? heldPiece = freezed,Object? isGameOver = null,}) {
  return _then(_Board(
grid: null == grid ? _self._grid : grid // ignore: cast_nullable_to_non_nullable
as Grid,currentPiece: freezed == currentPiece ? _self.currentPiece : currentPiece // ignore: cast_nullable_to_non_nullable
as Piece?,heldPiece: freezed == heldPiece ? _self.heldPiece : heldPiece // ignore: cast_nullable_to_non_nullable
as Piece?,isGameOver: null == isGameOver ? _self.isGameOver : isGameOver // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Board
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PieceCopyWith<$Res>? get currentPiece {
    if (_self.currentPiece == null) {
    return null;
  }

  return $PieceCopyWith<$Res>(_self.currentPiece!, (value) {
    return _then(_self.copyWith(currentPiece: value));
  });
}/// Create a copy of Board
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PieceCopyWith<$Res>? get heldPiece {
    if (_self.heldPiece == null) {
    return null;
  }

  return $PieceCopyWith<$Res>(_self.heldPiece!, (value) {
    return _then(_self.copyWith(heldPiece: value));
  });
}
}

// dart format on
