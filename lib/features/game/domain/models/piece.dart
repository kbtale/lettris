import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'piece.freezed.dart';

enum TetrominoType { I, L, J, O, S, Z, T }

class TetrominoBag {
  TetrominoBag({Random? random}) : _random = random ?? Random();

  final Random _random;
  final List<TetrominoType> _bag = [];

  TetrominoType next() {
    if (_bag.isEmpty) {
      _bag
        ..addAll(TetrominoType.values)
        ..shuffle(_random);
    }
    return _bag.removeAt(0);
  }
}

@freezed
abstract class Piece with _$Piece {
  const Piece._();

  const factory Piece({
    required List<List<bool>> shape,
    required int x,
    required int y,
    required int rotationState,
    required TetrominoType type,
    required List<List<String>> letters,
  }) = _Piece;

  factory Piece.create({
    required int x,
    required int y,
    required TetrominoType type,
    Random? random,
  }) {
    final shape = [for (final row in tetrominos[type]!) List<bool>.from(row)];
    return Piece(
      shape: shape,
      x: x,
      y: y,
      rotationState: 0,
      type: type,
      letters: _generateLettersForPiece(shape, random ?? Random()),
    );
  }

  static const String wildcard = '*';
  static const double wildcardChance = 0.02;
  static const Set<String> vowels = {'A', 'E', 'I', 'O', 'U'};

  static const Map<String, int> letterFrequency = {
    'E': 12, 'A': 9, 'I': 9, 'O': 8, 'N': 6, 'R': 6, 'T': 6, 'L': 4, 'S': 4, 'U': 4,
    'D': 4, 'G': 3, 'B': 2, 'C': 2, 'M': 2, 'P': 2, 'F': 2, 'H': 2, 'V': 2, 'W': 2,
    'Y': 2, 'K': 1, 'J': 1, 'X': 1, 'Q': 1, 'Z': 1,
  };

  static String weightedLetter(Random random, {required bool vowel}) {
    final pool = letterFrequency.entries.where((e) => vowels.contains(e.key) == vowel).toList();
    final total = pool.fold<int>(0, (sum, e) => sum + e.value);
    var roll = random.nextInt(total);
    for (final entry in pool) {
      roll -= entry.value;
      if (roll < 0) return entry.key;
    }
    return pool.last.key;
  }

  static List<List<String>> _generateLettersForPiece(List<List<bool>> shape, Random random) {
    final blockCount = shape.expand((row) => row).where((cell) => cell).length;
    final vowelCount = 1 + random.nextInt(2);
    final pool = [
      for (var i = 0; i < blockCount; i++)
        random.nextDouble() < wildcardChance ? wildcard : weightedLetter(random, vowel: i < vowelCount),
    ]..shuffle(random);
    var index = 0;
    return [
      for (final row in shape) [for (final cell in row) cell ? pool[index++] : ''],
    ];
  }

  static final Map<TetrominoType, List<List<bool>>> tetrominos = {
    TetrominoType.I: [
      [false, false, false, false],
      [true, true, true, true],
      [false, false, false, false],
      [false, false, false, false],
    ],
    TetrominoType.J: [
      [true, false, false],
      [true, true, true],
      [false, false, false],
    ],
    TetrominoType.L: [
      [false, false, true],
      [true, true, true],
      [false, false, false],
    ],
    TetrominoType.O: [
      [true, true],
      [true, true],
    ],
    TetrominoType.S: [
      [false, true, true],
      [true, true, false],
      [false, false, false],
    ],
    TetrominoType.Z: [
      [true, true, false],
      [false, true, true],
      [false, false, false],
    ],
    TetrominoType.T: [
      [false, true, false],
      [true, true, true],
      [false, false, false],
    ],
  };

  static const Map<TetrominoType, Color> colors = {
    TetrominoType.I: Color(0xFF2EC4D6),
    TetrominoType.L: Color(0xFFF08A3C),
    TetrominoType.J: Color(0xFF4C7DF0),
    TetrominoType.O: Color(0xFFF2C94C),
    TetrominoType.S: Color(0xFF3FBF7F),
    TetrominoType.Z: Color(0xFFE5484D),
    TetrominoType.T: Color(0xFFA066E8),
  };

  Color get color => colors[type]!;

  static const Map<int, List<(int, int)>> jlstzOffsetData = {
    0: [(0, 0), (0, 0), (0, 0), (0, 0), (0, 0)],
    1: [(0, 0), (1, 0), (1, -1), (0, 2), (1, 2)],
    2: [(0, 0), (0, 0), (0, 0), (0, 0), (0, 0)],
    3: [(0, 0), (-1, 0), (-1, -1), (0, 2), (-1, 2)],
  };

  static const Map<int, List<(int, int)>> iOffsetData = {
    0: [(0, 0), (-1, 0), (2, 0), (-1, 0), (2, 0)],
    1: [(-1, 0), (0, 0), (0, 0), (0, 1), (0, -2)],
    2: [(-1, 1), (1, 1), (-2, 1), (1, 0), (-2, 0)],
    3: [(0, 1), (0, 1), (0, 1), (0, -1), (0, 2)],
  };

  List<(int, int)> getWallKickData(int fromState, int toState) {
    if (type == TetrominoType.O) return const [(0, 0)];
    final table = type == TetrominoType.I ? iOffsetData : jlstzOffsetData;
    final from = table[fromState]!;
    final to = table[toState]!;
    final (baseX, baseY) = (from[0].$1 - to[0].$1, from[0].$2 - to[0].$2);
    return [
      for (var i = 0; i < from.length; i++)
        (from[i].$1 - to[i].$1 - baseX, -(from[i].$2 - to[i].$2 - baseY)),
    ];
  }

  Piece rotate({bool clockwise = true}) {
    final size = shape.length;
    final newShape = List.generate(size, (_) => List.filled(size, false));
    final newLetters = List.generate(size, (_) => List.filled(size, ''));
    for (var row = 0; row < size; row++) {
      for (var col = 0; col < size; col++) {
        final (r, c) = clockwise ? (col, size - 1 - row) : (size - 1 - col, row);
        newShape[r][c] = shape[row][col];
        newLetters[r][c] = letters[row][col];
      }
    }
    return copyWith(
      shape: newShape,
      letters: newLetters,
      rotationState: (rotationState + (clockwise ? 1 : 3)) % 4,
    );
  }

  Piece resetOrientation() {
    var piece = this;
    while (piece.rotationState != 0) {
      piece = piece.rotate(clockwise: false);
    }
    return piece;
  }

  Iterable<(int, int, String)> get cells sync* {
    for (var row = 0; row < shape.length; row++) {
      for (var col = 0; col < shape[row].length; col++) {
        if (shape[row][col]) yield (y + row, x + col, letters[row][col]);
      }
    }
  }
}
