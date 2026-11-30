import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../settings/domain/models/game_settings.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../domain/models/board.dart';
import '../../domain/models/game_results.dart';
import '../../domain/models/piece.dart';
import '../../domain/services/dictionary_service.dart';
import 'achievement_controller.dart';

enum GameStatus { playing, paused, gameOver }

final randomProvider = Provider<Random>((ref) => Random());

final wordValidatorProvider = Provider<bool Function(String)>((ref) {
  ref.watch(wordSetsProvider);
  return ref.watch(dictionaryServiceProvider).isValidWord;
});

final gameControllerProvider = NotifierProvider.autoDispose<GameController, GameState>(GameController.new);

class GameState {
  const GameState({
    required this.board,
    required this.upcomingPieces,
    this.score = 0,
    this.highScore = 0,
    this.level = 1,
    this.linesCleared = 0,
    this.wordsCleared = 0,
    this.status = GameStatus.playing,
    this.canHold = true,
    this.lastClear,
    this.clearEvent = 0,
    this.recentWords = const [],
    this.bestWord,
    this.totalCascades = 0,
    this.isNewHighScore = false,
    this.lockCount = 0,
  });

  final Board board;
  final List<Piece> upcomingPieces;
  final int score;
  final int highScore;
  final int level;
  final int linesCleared;
  final int wordsCleared;
  final GameStatus status;
  final bool canHold;
  final ClearResult? lastClear;
  final int clearEvent;
  final List<ClearedWord> recentWords;
  final ClearedWord? bestWord;
  final int totalCascades;
  final bool isNewHighScore;
  final int lockCount;

  bool get isPaused => status == GameStatus.paused;
  bool get isGameOver => status == GameStatus.gameOver;

  GameState copyWith({
    Board? board,
    List<Piece>? upcomingPieces,
    int? score,
    int? highScore,
    int? level,
    int? linesCleared,
    int? wordsCleared,
    GameStatus? status,
    bool? canHold,
    ClearResult? lastClear,
    int? clearEvent,
    List<ClearedWord>? recentWords,
    ClearedWord? bestWord,
    int? totalCascades,
    bool? isNewHighScore,
    int? lockCount,
  }) {
    return GameState(
      board: board ?? this.board,
      upcomingPieces: upcomingPieces ?? this.upcomingPieces,
      score: score ?? this.score,
      highScore: highScore ?? this.highScore,
      level: level ?? this.level,
      linesCleared: linesCleared ?? this.linesCleared,
      wordsCleared: wordsCleared ?? this.wordsCleared,
      status: status ?? this.status,
      canHold: canHold ?? this.canHold,
      lastClear: lastClear ?? this.lastClear,
      clearEvent: clearEvent ?? this.clearEvent,
      recentWords: recentWords ?? this.recentWords,
      bestWord: bestWord ?? this.bestWord,
      totalCascades: totalCascades ?? this.totalCascades,
      isNewHighScore: isNewHighScore ?? this.isNewHighScore,
      lockCount: lockCount ?? this.lockCount,
    );
  }
}

class GameController extends Notifier<GameState> {
  static const int rows = 20;
  static const int cols = 10;
  static const int queueSize = 5;
  static const int recentWordLimit = 12;
  static const String highScoreKey = 'high_score';
  static const Duration softDropInterval = Duration(milliseconds: 45);

  Timer? _gravityTimer;
  Timer? _softDropTimer;
  late Random _random;
  late TetrominoBag _bag;

  static int levelFor({required int words, required int lines}) => 1 + (words + lines * 2) ~/ 6;

  static Duration dropIntervalFor(int level) {
    final ms = (1000 * pow(0.85, max(0, level - 1))).round();
    return Duration(milliseconds: max(80, ms));
  }

  @override
  GameState build() {
    _random = ref.watch(randomProvider);
    ref.onDispose(_stopTimers);
    final initial = _freshState(highScore: 0);
    _restartGravity(initial.level);
    _loadHighScore();
    return initial;
  }

  GameState _freshState({required int highScore}) {
    _bag = TetrominoBag(random: _random);
    final current = _spawn(_bag.next());
    final queue = List.generate(queueSize, (_) => _spawn(_bag.next()));
    return GameState(
      board: Board.empty(rows: rows, cols: cols).copyWith(currentPiece: current),
      upcomingPieces: queue,
      highScore: highScore,
    );
  }

  Piece _spawn(TetrominoType type) {
    final width = Piece.tetrominos[type]!.first.length;
    return Piece.create(x: (cols - width) ~/ 2, y: 0, type: type, random: _random);
  }

  Future<void> _loadHighScore() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getInt(highScoreKey) ?? 0;
    if (!ref.mounted || stored <= state.highScore) return;
    state = state.copyWith(highScore: stored);
  }

  Future<void> _saveHighScore(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(highScoreKey, value);
  }

  void _restartGravity(int level) {
    _gravityTimer?.cancel();
    _gravityTimer = Timer.periodic(dropIntervalFor(level), (_) => _gravityStep());
  }

  void _stopTimers() {
    _gravityTimer?.cancel();
    _softDropTimer?.cancel();
    _gravityTimer = null;
    _softDropTimer = null;
  }

  bool get _canAct => state.status == GameStatus.playing && state.board.currentPiece != null;

  void _gravityStep() {
    if (!_canAct) return;
    if (!_shift(0, 1)) _lockCurrent();
  }

  bool _shift(int dx, int dy) {
    final piece = state.board.currentPiece!;
    if (!state.board.isValidMove(piece.x + dx, piece.y + dy, piece.shape)) return false;
    state = state.copyWith(board: state.board.copyWith(currentPiece: piece.copyWith(x: piece.x + dx, y: piece.y + dy)));
    return true;
  }

  void moveLeft() {
    if (_canAct) _shift(-1, 0);
  }

  void moveRight() {
    if (_canAct) _shift(1, 0);
  }

  void rotate({bool? clockwise}) {
    if (!_canAct) return;
    final direction = clockwise ??
        ref.read(settingsControllerProvider).rotationDirection == RotationDirection.clockwise;
    final rotated = state.board.tryRotate(state.board.currentPiece!, clockwise: direction);
    if (rotated == null) return;
    state = state.copyWith(board: state.board.copyWith(currentPiece: rotated));
  }

  void softDropStep() {
    if (!_canAct) return;
    if (_shift(0, 1)) {
      state = state.copyWith(score: state.score + 1);
    } else {
      _lockCurrent();
    }
  }

  void startSoftDrop() {
    if (_softDropTimer != null || !_canAct) return;
    softDropStep();
    _softDropTimer = Timer.periodic(softDropInterval, (_) => softDropStep());
  }

  void endSoftDrop() {
    _softDropTimer?.cancel();
    _softDropTimer = null;
  }

  void hardDrop() {
    if (!_canAct) return;
    final shadow = state.board.getShadowPiece()!;
    final distance = shadow.y - state.board.currentPiece!.y;
    state = state.copyWith(
      board: state.board.copyWith(currentPiece: shadow),
      score: state.score + distance * 2,
    );
    _lockCurrent();
  }

  void holdPiece() {
    if (!_canAct || !state.canHold) return;
    final current = state.board.currentPiece!.resetOrientation();
    final held = state.board.heldPiece;
    final stored = _spawn(current.type).copyWith(letters: current.letters);
    if (held == null) {
      state = state.copyWith(board: state.board.copyWith(heldPiece: stored), canHold: false);
      _advanceQueue();
      return;
    }
    final incoming = _spawn(held.type).copyWith(letters: held.letters);
    state = state.copyWith(
      board: state.board.copyWith(heldPiece: stored, currentPiece: incoming),
      canHold: false,
    );
  }

  void togglePause() {
    if (state.status == GameStatus.gameOver) return;
    if (state.status == GameStatus.playing) {
      _stopTimers();
      state = state.copyWith(status: GameStatus.paused);
    } else {
      state = state.copyWith(status: GameStatus.playing);
      _restartGravity(state.level);
    }
  }

  void pause() {
    if (state.status == GameStatus.playing) togglePause();
  }

  void restartGame() {
    _stopTimers();
    state = _freshState(highScore: state.highScore);
    _restartGravity(state.level);
  }

  void _advanceQueue() {
    final next = state.upcomingPieces.first;
    final queue = [...state.upcomingPieces.skip(1), _spawn(_bag.next())];
    if (!state.board.isValidMove(next.x, next.y, next.shape)) {
      _endGame(queue);
      return;
    }
    state = state.copyWith(
      board: state.board.copyWith(currentPiece: next),
      upcomingPieces: queue,
    );
  }

  void _endGame(List<Piece> queue) {
    _stopTimers();
    state = state.copyWith(
      board: state.board.copyWith(currentPiece: null, isGameOver: true),
      upcomingPieces: queue,
      status: GameStatus.gameOver,
    );
  }

  void _lockCurrent() {
    endSoftDrop();
    final settings = ref.read(settingsControllerProvider);
    final locked = state.board.lockPiece();
    final result = locked.resolveClears(
      ref.read(wordValidatorProvider),
      rules: WordRules(
        minLength: settings.minWordLength,
        allowHorizontal: settings.allowHorizontalWords,
        allowVertical: settings.allowVerticalWords,
      ),
    );
    final board = locked.copyWith(grid: result.newGrid);
    state = state.copyWith(lockCount: state.lockCount + 1);

    if (result.isEmpty) {
      state = state.copyWith(board: board, canHold: true);
    } else {
      _applyClear(board, result);
    }
    _advanceQueue();
  }

  void _applyClear(Board board, ClearResult result) {
    final words = state.wordsCleared + result.words.length;
    final lines = state.linesCleared + result.linesCleared;
    final score = state.score + result.score;
    final level = levelFor(words: words, lines: lines);
    final best = [?state.bestWord, ...result.words].fold<ClearedWord?>(
      null,
      (best, w) => best == null || w.points > best.points ? w : best,
    );
    final beatHigh = score > state.highScore;
    if (beatHigh) _saveHighScore(score);

    final levelChanged = level != state.level;
    state = state.copyWith(
      board: board,
      canHold: true,
      score: score,
      highScore: beatHigh ? score : state.highScore,
      isNewHighScore: state.isNewHighScore || beatHigh,
      wordsCleared: words,
      linesCleared: lines,
      level: level,
      lastClear: result,
      clearEvent: state.clearEvent + 1,
      recentWords: [...result.words.reversed, ...state.recentWords].take(recentWordLimit).toList(),
      bestWord: best,
      totalCascades: state.totalCascades + max(0, result.cascades - 1),
    );
    if (levelChanged) _restartGravity(level);
    _reportAchievements(result, score);
  }

  void _reportAchievements(ClearResult result, int score) {
    final achievements = ref.read(achievementControllerProvider.notifier);
    for (final word in result.words) {
      achievements.onWordFormed(word.text);
    }
    for (var i = 0; i < result.linesCleared; i++) {
      achievements.onPerfectLine();
    }
    achievements.onScoreUpdate(score);
  }
}
