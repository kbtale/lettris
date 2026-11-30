import 'board.dart';

class Position {
  const Position(this.row, this.col);

  final int row;
  final int col;

  @override
  bool operator ==(Object other) => other is Position && other.row == row && other.col == col;

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => 'Position($row, $col)';
}

class WordRules {
  const WordRules({
    this.minLength = 3,
    this.allowHorizontal = true,
    this.allowVertical = true,
  });

  final int minLength;
  final bool allowHorizontal;
  final bool allowVertical;
}

class WordMatch {
  const WordMatch({
    required this.positions,
    required this.word,
    required this.isHorizontal,
  });

  final List<Position> positions;
  final String word;
  final bool isHorizontal;
}

class ClearedWord {
  const ClearedWord({
    required this.text,
    required this.points,
    required this.cascade,
    required this.isVertical,
    required this.positions,
  });

  final String text;
  final int points;
  final int cascade;
  final bool isVertical;
  final List<Position> positions;
}

class ClearResult {
  const ClearResult({
    required this.newGrid,
    required this.score,
    required this.words,
    required this.linesCleared,
    required this.cascades,
    required this.clearedPositions,
  });

  final List<List<CellData?>> newGrid;
  final int score;
  final List<ClearedWord> words;
  final int linesCleared;
  final int cascades;
  final Set<Position> clearedPositions;

  bool get isEmpty => words.isEmpty && linesCleared == 0;
}
