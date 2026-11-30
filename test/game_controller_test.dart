import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lettris/features/game/domain/models/piece.dart';
import 'package:lettris/features/game/presentation/controllers/game_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

ProviderContainer makeContainer() {
  final container = ProviderContainer(
    overrides: [
      randomProvider.overrideWithValue(Random(42)),
      wordValidatorProvider.overrideWithValue((_) => false),
    ],
  );
  container.listen(gameControllerProvider, (_, _) {});
  return container;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('starts with a current piece and a five piece queue from one bag', () {
    final container = makeContainer();
    addTearDown(container.dispose);
    final state = container.read(gameControllerProvider);
    expect(state.board.currentPiece, isNotNull);
    expect(state.upcomingPieces.length, 5);
    final types = [state.board.currentPiece!.type, ...state.upcomingPieces.map((p) => p.type)];
    expect(types.toSet().length, 6);
  });

  test('spawning consumes exactly one piece from the queue', () {
    final container = makeContainer();
    addTearDown(container.dispose);
    final controller = container.read(gameControllerProvider.notifier);
    final seen = <TetrominoType>[];
    var state = container.read(gameControllerProvider);
    seen.add(state.board.currentPiece!.type);
    for (var i = 0; i < 6; i++) {
      final expectedNext = state.upcomingPieces.first;
      final expectedQueue = state.upcomingPieces.skip(1).toList();
      if (i.isEven) {
        for (var m = 0; m < 4; m++) {
          controller.moveLeft();
        }
      } else {
        for (var m = 0; m < 4; m++) {
          controller.moveRight();
        }
      }
      controller.hardDrop();
      state = container.read(gameControllerProvider);
      expect(state.board.currentPiece!.letters, expectedNext.letters);
      expect(state.upcomingPieces.take(4).map((p) => p.letters).toList(), expectedQueue.map((p) => p.letters).toList());
      expect(state.upcomingPieces.length, 5);
      seen.add(state.board.currentPiece!.type);
    }
    expect(seen.toSet().length, 7);
  });

  test('hold advances the queue once and can only be used once per piece', () {
    final container = makeContainer();
    addTearDown(container.dispose);
    final controller = container.read(gameControllerProvider.notifier);
    final before = container.read(gameControllerProvider);
    final current = before.board.currentPiece!;
    final next = before.upcomingPieces.first;

    controller.holdPiece();
    final afterHold = container.read(gameControllerProvider);
    expect(afterHold.board.heldPiece!.letters, current.letters);
    expect(afterHold.board.currentPiece!.letters, next.letters);
    expect(afterHold.upcomingPieces.first.letters, before.upcomingPieces[1].letters);

    controller.holdPiece();
    expect(container.read(gameControllerProvider).board.currentPiece!.letters, next.letters);

    controller.hardDrop();
    controller.holdPiece();
    expect(container.read(gameControllerProvider).board.currentPiece!.letters, current.letters);
  });

  test('pause blocks input and restart resets the match', () {
    final container = makeContainer();
    addTearDown(container.dispose);
    final controller = container.read(gameControllerProvider.notifier);
    controller.hardDrop();
    controller.togglePause();
    expect(container.read(gameControllerProvider).status, GameStatus.paused);
    final pausedPiece = container.read(gameControllerProvider).board.currentPiece!;
    controller.moveLeft();
    controller.hardDrop();
    expect(container.read(gameControllerProvider).board.currentPiece!.x, pausedPiece.x);
    controller.togglePause();
    expect(container.read(gameControllerProvider).status, GameStatus.playing);

    controller.restartGame();
    final state = container.read(gameControllerProvider);
    expect(state.score, 0);
    expect(state.level, 1);
    expect(state.board.heldPiece, isNull);
    expect(state.board.grid.expand((r) => r).every((c) => c == null), true);
  });

  test('levels advance from words and lines and speed up the drop interval', () {
    expect(GameController.levelFor(words: 0, lines: 0), 1);
    expect(GameController.levelFor(words: 6, lines: 0), greaterThan(1));
    expect(GameController.levelFor(words: 0, lines: 6), greaterThan(1));
    expect(GameController.dropIntervalFor(5), lessThan(GameController.dropIntervalFor(1)));
    expect(GameController.dropIntervalFor(99).inMilliseconds, greaterThanOrEqualTo(80));
  });
}
