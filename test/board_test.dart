import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lettris/features/game/domain/models/board.dart';
import 'package:lettris/features/game/domain/models/game_results.dart';
import 'package:lettris/features/game/domain/models/piece.dart';

List<List<CellData?>> emptyGrid() => List.generate(20, (_) => List<CellData?>.filled(10, null));

void place(List<List<CellData?>> grid, int row, int col, String text, {bool vertical = false}) {
  for (var i = 0; i < text.length; i++) {
    final r = vertical ? row + i : row;
    final c = vertical ? col : col + i;
    grid[r][c] = CellData(letter: text[i], color: Colors.blue);
  }
}

bool Function(String) validator(Set<String> words) {
  return (candidate) {
    final lower = candidate.toLowerCase();
    if (!lower.contains('*')) return words.contains(lower);
    return words.any((w) {
      if (w.length != lower.length) return false;
      for (var i = 0; i < w.length; i++) {
        if (lower[i] != '*' && lower[i] != w[i]) return false;
      }
      return true;
    });
  };
}

void main() {
  group('Board basics', () {
    test('empty board creation', () {
      final board = Board.empty(rows: 20, cols: 10);
      expect(board.rows, 20);
      expect(board.cols, 10);
      expect(board.isGameOver, false);
      expect(board.grid.expand((r) => r).every((c) => c == null), true);
    });

    test('isValidMove bounds and collisions', () {
      final grid = emptyGrid();
      grid[10][5] = const CellData(letter: 'X', color: Colors.red);
      final board = Board(grid: grid);
      final square = [
        [true, true],
        [true, true],
      ];
      expect(board.isValidMove(0, 0, square), true);
      expect(board.isValidMove(-1, 0, square), false);
      expect(board.isValidMove(9, 0, square), false);
      expect(board.isValidMove(0, 19, square), false);
      expect(board.isValidMove(5, 10, [[true]]), false);
      expect(board.isValidMove(4, 10, [[true]]), true);
    });
  });

  group('Word detection', () {
    test('finds a word embedded inside a longer tile run', () {
      final grid = emptyGrid();
      place(grid, 19, 0, 'QWORDZ');
      final result = Board(grid: grid).resolveClears(validator({'word'}));
      expect(result.words.map((w) => w.text), ['WORD']);
      expect(result.newGrid[19][0]?.letter, 'Q');
      expect(result.newGrid[19][1], null);
      expect(result.newGrid[19][4], null);
      expect(result.newGrid[19][5]?.letter, 'Z');
    });

    test('prefers the longest non-overlapping words', () {
      final grid = emptyGrid();
      place(grid, 19, 0, 'STONECAT');
      final result = Board(grid: grid).resolveClears(validator({'stone', 'one', 'ton', 'cat'}));
      expect(result.words.map((w) => w.text).toSet(), {'STONE', 'CAT'});
    });

    test('scores three letter words', () {
      final grid = emptyGrid();
      place(grid, 19, 0, 'CAT');
      final result = Board(grid: grid).resolveClears(validator({'cat'}));
      expect(result.words.single.text, 'CAT');
      expect(result.score, greaterThanOrEqualTo(100));
    });

    test('respects minimum word length and direction toggles', () {
      final grid = emptyGrid();
      place(grid, 19, 0, 'CAT');
      place(grid, 15, 9, 'WORD', vertical: true);
      final board = Board(grid: grid);
      final valid = validator({'cat', 'word'});
      expect(
        board.resolveClears(valid, rules: const WordRules(minLength: 4)).words.map((w) => w.text),
        ['WORD'],
      );
      expect(
        board.resolveClears(valid, rules: const WordRules(allowVertical: false)).words.map((w) => w.text),
        ['CAT'],
      );
      expect(
        board.resolveClears(valid, rules: const WordRules(allowHorizontal: false)).words.map((w) => w.text),
        ['WORD'],
      );
    });

    test('wildcard tiles match any letter', () {
      final grid = emptyGrid();
      place(grid, 19, 2, 'F*AME');
      final result = Board(grid: grid).resolveClears(validator({'flame'}));
      expect(result.words.single.text, 'F*AME');
    });

    test('gravity triggers cascades with escalating multipliers', () {
      final grid = emptyGrid();
      place(grid, 19, 0, 'CATGX');
      place(grid, 18, 1, 'DO');
      final result = Board(grid: grid).resolveClears(validator({'cat', 'dog'}));
      expect(result.words.map((w) => w.text).toList(), ['CAT', 'DOG']);
      expect(result.cascades, 2);
      expect(result.words[1].cascade, 2);
      expect(result.words[1].points, greaterThan(result.words[0].points));
      expect(result.newGrid[19][1], null);
      expect(result.newGrid[19][4]?.letter, 'X');
    });

    test('clears complete lines', () {
      final grid = emptyGrid();
      place(grid, 19, 0, 'BBBBBBBBBB');
      final result = Board(grid: grid).resolveClears((_) => false);
      expect(result.linesCleared, 1);
      expect(result.score, 100);
      expect(result.newGrid[19].every((c) => c == null), true);
    });

    test('reports cleared positions', () {
      final grid = emptyGrid();
      place(grid, 19, 0, 'CAT');
      final result = Board(grid: grid).resolveClears(validator({'cat'}));
      expect(result.clearedPositions, containsAll([Position(19, 0), Position(19, 1), Position(19, 2)]));
    });
  });

  group('Rotation with wall kicks', () {
    test('vertical I piece against the left wall kicks into place', () {
      final piece = Piece.create(x: 0, y: 5, type: TetrominoType.I, random: Random(1)).rotate();
      final atWall = piece.copyWith(x: -2);
      final board = Board.empty(rows: 20, cols: 10);
      expect(board.isValidMove(atWall.x, atWall.y, atWall.shape), true);
      final rotated = board.tryRotate(atWall);
      expect(rotated, isNotNull);
      expect(rotated!.rotationState, 2);
      expect(board.isValidMove(rotated.x, rotated.y, rotated.shape), true);
    });

    test('returns null when no kick fits', () {
      final grid = List.generate(20, (_) => List<CellData?>.filled(10, const CellData(letter: 'A')));
      grid[0][4] = null;
      for (var c = 3; c < 6; c++) {
        grid[1][c] = null;
      }
      final piece = Piece.create(x: 3, y: 0, type: TetrominoType.T, random: Random(1));
      final board = Board(grid: grid);
      expect(board.isValidMove(piece.x, piece.y, piece.shape), true);
      expect(board.tryRotate(piece), isNull);
    });
  });
}
