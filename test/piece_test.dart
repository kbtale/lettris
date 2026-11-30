import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:lettris/features/game/domain/models/piece.dart';

void main() {
  group('Piece letters', () {
    test('uses weighted letters with balanced vowels', () {
      final random = Random(7);
      final counts = <String, int>{};
      var total = 0;
      for (var i = 0; i < 3000; i++) {
        final type = TetrominoType.values[i % TetrominoType.values.length];
        final piece = Piece.create(x: 3, y: 0, type: type, random: random);
        final letters = [
          for (final row in piece.letters)
            for (final letter in row)
              if (letter.isNotEmpty) letter,
        ];
        expect(letters.length, 4);
        final vowelCount = letters.where(Piece.vowels.contains).length;
        expect(vowelCount, lessThanOrEqualTo(2));
        for (final letter in letters) {
          counts[letter] = (counts[letter] ?? 0) + 1;
          total++;
        }
      }
      final rare = ['Q', 'X', 'Z', 'J'].fold<int>(0, (sum, l) => sum + (counts[l] ?? 0));
      expect(rare / total, lessThan(0.06));
      expect((counts['E'] ?? 0), greaterThan(counts['Q'] ?? 0));
      expect((counts['T'] ?? 0), greaterThan((counts['Z'] ?? 0) * 2));
      final wildcards = counts[Piece.wildcard] ?? 0;
      expect(wildcards, greaterThan(0));
      expect(wildcards / total, lessThan(0.05));
    });
  });

  group('7-bag', () {
    test('every group of seven contains each tetromino once', () {
      final bag = TetrominoBag(random: Random(3));
      for (var round = 0; round < 4; round++) {
        final drawn = List.generate(7, (_) => bag.next());
        expect(drawn.toSet().length, 7);
      }
    });
  });

  group('SRS wall kicks', () {
    test('JLSTZ 0 to 1 kick table matches SRS in screen coordinates', () {
      final piece = Piece.create(x: 3, y: 0, type: TetrominoType.T, random: Random(1));
      expect(piece.getWallKickData(0, 1), [(0, 0), (-1, 0), (-1, -1), (0, 2), (-1, 2)]);
    });

    test('I 0 to 1 kick table matches SRS in screen coordinates', () {
      final piece = Piece.create(x: 3, y: 0, type: TetrominoType.I, random: Random(1));
      expect(piece.getWallKickData(0, 1), [(0, 0), (-2, 0), (1, 0), (-2, 1), (1, -2)]);
    });

    test('rotating four times restores the original shape', () {
      final piece = Piece.create(x: 3, y: 0, type: TetrominoType.L, random: Random(1));
      var rotated = piece;
      for (var i = 0; i < 4; i++) {
        rotated = rotated.rotate();
      }
      expect(rotated.shape, piece.shape);
      expect(rotated.letters, piece.letters);
      expect(rotated.rotationState, 0);
    });
  });
}
