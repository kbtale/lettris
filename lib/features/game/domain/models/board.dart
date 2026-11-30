import 'package:material_ui/material_ui.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'game_results.dart';
import 'piece.dart';
import 'scoring_system.dart';

part 'board.freezed.dart';

typedef Grid = List<List<CellData?>>;

@freezed
abstract class CellData with _$CellData {
  const factory CellData({
    Color? color,
    String? letter,
  }) = _CellData;
}

@freezed
abstract class Board with _$Board {
  const Board._();

  const factory Board({
    required Grid grid,
    Piece? currentPiece,
    Piece? heldPiece,
    @Default(false) bool isGameOver,
  }) = _Board;

  factory Board.empty({required int rows, required int cols}) {
    return Board(grid: List.generate(rows, (_) => List<CellData?>.filled(cols, null)));
  }

  int get rows => grid.length;
  int get cols => grid[0].length;

  static const int maxCascades = 32;

  Board lockPiece() {
    final piece = currentPiece;
    if (piece == null) return this;
    final newGrid = _copy(grid);
    for (final (row, col, letter) in piece.cells) {
      if (row >= 0 && row < rows && col >= 0 && col < cols) {
        newGrid[row][col] = CellData(color: piece.color, letter: letter);
      }
    }
    return copyWith(grid: newGrid, currentPiece: null);
  }

  ClearResult resolveClears(
    bool Function(String) isValidWord, {
    WordRules rules = const WordRules(),
  }) {
    var working = _copy(grid);
    final words = <ClearedWord>[];
    final cleared = <Position>{};
    var totalScore = 0;
    var totalLines = 0;
    var cascade = 0;

    while (cascade < maxCascades) {
      final matches = findWords(working, isValidWord, rules);
      final fullRows = [
        for (var r = 0; r < working.length; r++)
          if (working[r].every((cell) => cell != null)) r,
      ];
      if (matches.isEmpty && fullRows.isEmpty) break;
      cascade++;

      final combo = ScoringSystem.comboMultiplier(matches.length);
      final stepPositions = <Position>{};
      for (final match in matches) {
        final score = WordScore(
          word: match.word,
          isVertical: !match.isHorizontal,
          isPerfectLine: match.isHorizontal && match.word.length == working[0].length,
        );
        final points = score.points * combo * cascade;
        totalScore += points;
        words.add(ClearedWord(
          text: match.word,
          points: points,
          cascade: cascade,
          isVertical: !match.isHorizontal,
          positions: match.positions,
        ));
        stepPositions.addAll(match.positions);
      }
      for (final row in fullRows) {
        for (var col = 0; col < working[row].length; col++) {
          stepPositions.add(Position(row, col));
        }
      }
      totalLines += fullRows.length;
      totalScore += ScoringSystem.calculateLinesClearedScore(fullRows.length) * cascade;

      for (final pos in stepPositions) {
        working[pos.row][pos.col] = null;
      }
      cleared.addAll(stepPositions);
      working = applyGravity(working);
    }

    return ClearResult(
      newGrid: working,
      score: totalScore,
      words: words,
      linesCleared: totalLines,
      cascades: cascade,
      clearedPositions: cleared,
    );
  }

  static List<WordMatch> findWords(Grid grid, bool Function(String) isValidWord, WordRules rules) {
    final matches = <WordMatch>[];
    final rowCount = grid.length;
    final colCount = grid[0].length;
    if (rules.allowHorizontal) {
      for (var r = 0; r < rowCount; r++) {
        matches.addAll(_scanLine(
          [for (var c = 0; c < colCount; c++) Position(r, c)],
          grid,
          isValidWord,
          rules.minLength,
          horizontal: true,
        ));
      }
    }
    if (rules.allowVertical) {
      for (var c = 0; c < colCount; c++) {
        matches.addAll(_scanLine(
          [for (var r = 0; r < rowCount; r++) Position(r, c)],
          grid,
          isValidWord,
          rules.minLength,
          horizontal: false,
        ));
      }
    }
    return matches;
  }

  static List<WordMatch> _scanLine(
    List<Position> line,
    Grid grid,
    bool Function(String) isValidWord,
    int minLength, {
    required bool horizontal,
  }) {
    final matches = <WordMatch>[];
    var run = <Position>[];
    for (final pos in [...line, null]) {
      final letter = pos == null ? null : grid[pos.row][pos.col]?.letter;
      if (pos != null && letter != null && letter.isNotEmpty) {
        run.add(pos);
        continue;
      }
      if (run.length >= minLength) {
        matches.addAll(_bestWordsInRun(run, grid, isValidWord, minLength, horizontal));
      }
      run = <Position>[];
    }
    return matches;
  }

  static List<WordMatch> _bestWordsInRun(
    List<Position> run,
    Grid grid,
    bool Function(String) isValidWord,
    int minLength,
    bool horizontal,
  ) {
    final text = run.map((p) => grid[p.row][p.col]!.letter!).join();
    final taken = List<bool>.filled(run.length, false);
    final found = <(int, int)>[];
    for (var length = run.length; length >= minLength; length--) {
      for (var start = 0; start + length <= run.length; start++) {
        if (taken.sublist(start, start + length).any((t) => t)) continue;
        if (!isValidWord(text.substring(start, start + length))) continue;
        for (var i = start; i < start + length; i++) {
          taken[i] = true;
        }
        found.add((start, length));
      }
    }
    found.sort((a, b) => a.$1.compareTo(b.$1));
    return [
      for (final (start, length) in found)
        WordMatch(
          positions: run.sublist(start, start + length),
          word: text.substring(start, start + length),
          isHorizontal: horizontal,
        ),
    ];
  }

  static Grid applyGravity(Grid grid) {
    final rowCount = grid.length;
    final colCount = grid[0].length;
    final result = List.generate(rowCount, (_) => List<CellData?>.filled(colCount, null));
    for (var col = 0; col < colCount; col++) {
      var target = rowCount - 1;
      for (var row = rowCount - 1; row >= 0; row--) {
        final cell = grid[row][col];
        if (cell != null) {
          result[target--][col] = cell;
        }
      }
    }
    return result;
  }

  Piece? getShadowPiece() {
    final piece = currentPiece;
    if (piece == null) return null;
    var y = piece.y;
    while (isValidMove(piece.x, y + 1, piece.shape)) {
      y++;
    }
    return piece.copyWith(y: y);
  }

  Piece? tryRotate(Piece piece, {bool clockwise = true}) {
    final rotated = piece.rotate(clockwise: clockwise);
    for (final (dx, dy) in piece.getWallKickData(piece.rotationState, rotated.rotationState)) {
      final x = piece.x + dx;
      final y = piece.y + dy;
      if (isValidMove(x, y, rotated.shape)) return rotated.copyWith(x: x, y: y);
    }
    return null;
  }

  bool isValidMove(int x, int y, List<List<bool>> shape) {
    for (var row = 0; row < shape.length; row++) {
      for (var col = 0; col < shape[row].length; col++) {
        if (!shape[row][col]) continue;
        final boardRow = y + row;
        final boardCol = x + col;
        if (boardRow < 0 || boardRow >= rows || boardCol < 0 || boardCol >= cols) return false;
        if (grid[boardRow][boardCol] != null) return false;
      }
    }
    return true;
  }

  static Grid _copy(Grid grid) => [for (final row in grid) List<CellData?>.from(row)];
}
