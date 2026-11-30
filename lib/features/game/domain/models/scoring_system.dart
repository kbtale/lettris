import 'piece.dart';

class ScoringSystem {
  static const Map<String, int> letterPoints = {
    'A': 10, 'E': 10, 'I': 10, 'O': 10, 'U': 10,
    'N': 10, 'R': 10, 'T': 10, 'L': 10, 'S': 10,
    'D': 20, 'G': 20, 'B': 20, 'C': 20, 'M': 20, 'P': 20,
    'F': 30, 'H': 30, 'V': 30, 'W': 30, 'Y': 30,
    'K': 50, 'J': 50, 'X': 50, 'Q': 50, 'Z': 50,
  };

  static int tileValue(String letter) {
    if (letter == Piece.wildcard) return 0;
    return (letterPoints[letter.toUpperCase()] ?? 0) ~/ 10;
  }

  static int getBaseWordPoints(int length) {
    if (length < 3) return 0;
    switch (length) {
      case 3:
        return 100;
      case 4:
        return 200;
      case 5:
        return 400;
      case 6:
        return 800;
      case 7:
        return 1600;
      default:
        return 2000 + (400 * (length - 8));
    }
  }

  static int getLetterPoints(String word) {
    return word.split('').fold(0, (sum, letter) => sum + (letterPoints[letter.toUpperCase()] ?? 0));
  }

  static int calculateWordScore({
    required String word,
    required bool isVertical,
    required bool isPerfectLine,
  }) {
    if (word.length < 3) return 0;
    var totalPoints = getBaseWordPoints(word.length) + getLetterPoints(word);
    if (isVertical) totalPoints = (totalPoints * 1.5).round();
    if (isPerfectLine) totalPoints = (totalPoints * 3) + 1000;
    return totalPoints;
  }

  static int comboMultiplier(int wordCount) {
    if (wordCount >= 4) return 5;
    if (wordCount <= 1) return 1;
    return wordCount;
  }

  static int calculateCombinationScore(List<WordScore> words) {
    final totalPoints = words.fold(0, (sum, word) => sum + word.points);
    return totalPoints * comboMultiplier(words.length);
  }

  static int calculateLinesClearedScore(int lines) {
    switch (lines) {
      case 0:
        return 0;
      case 1:
        return 100;
      case 2:
        return 300;
      case 3:
        return 500;
      default:
        return 800 + 400 * (lines - 4);
    }
  }
}

class WordScore {
  WordScore({
    required this.word,
    required this.isVertical,
    required this.isPerfectLine,
  }) : points = ScoringSystem.calculateWordScore(
          word: word,
          isVertical: isVertical,
          isPerfectLine: isPerfectLine,
        );

  final String word;
  final bool isVertical;
  final bool isPerfectLine;
  final int points;
}
