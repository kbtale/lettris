import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../settings/domain/models/game_settings.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../controllers/game_controller.dart';
import '../controllers/game_feedback.dart';
import '../controllers/key_bindings.dart';
import '../widgets/board_view.dart';
import '../widgets/game_overlays.dart';
import '../widgets/game_panels.dart';

class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key});

  static const wideBreakpoint = 900.0;

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  final _focus = FocusNode(debugLabel: 'game');
  late final AppLifecycleListener _lifecycle;
  Offset _drag = Offset.zero;
  bool _dragSoft = false;

  GameController get _game => ref.read(gameControllerProvider.notifier);

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: () => _game.pause(), onInactive: () => _game.pause());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _toggleMute() {
    ref.read(settingsControllerProvider.notifier).update((s) => s.copyWith(soundEnabled: !s.soundEnabled));
  }

  void _rotate({bool? clockwise}) {
    final before = ref.read(gameControllerProvider).board.currentPiece;
    _game.rotate(clockwise: clockwise);
    if (ref.read(gameControllerProvider).board.currentPiece != before) ref.read(feedbackProvider).rotate();
  }

  void _hold() {
    final before = ref.read(gameControllerProvider).board.heldPiece;
    _game.holdPiece();
    if (ref.read(gameControllerProvider).board.heldPiece != before) ref.read(feedbackProvider).hold();
  }

  void _menu() => Navigator.of(context).maybePop();

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final custom = ref.read(settingsControllerProvider).customControls;
    final action = KeyBindings.actionFor(event.logicalKey, custom);
    if (action == null) return KeyEventResult.ignored;
    if (event is KeyUpEvent) {
      if (action == GameAction.softDrop) _game.endSoftDrop();
      return KeyEventResult.handled;
    }
    final repeat = event is KeyRepeatEvent;
    switch (action) {
      case GameAction.moveLeft:
        _game.moveLeft();
      case GameAction.moveRight:
        _game.moveRight();
      case GameAction.softDrop:
        if (!repeat) _game.startSoftDrop();
      case GameAction.hardDrop:
        if (!repeat) _game.hardDrop();
      case GameAction.rotateCw:
        if (!repeat) _rotate(clockwise: true);
      case GameAction.rotateCcw:
        if (!repeat) _rotate(clockwise: false);
      case GameAction.hold:
        if (!repeat) _hold();
      case GameAction.pause:
        if (!repeat) _game.togglePause();
      case GameAction.restart:
        if (!repeat) _game.restartGame();
      case GameAction.mute:
        if (!repeat) _toggleMute();
    }
    return KeyEventResult.handled;
  }

  void _listenFeedback(GameState? prev, GameState next) {
    if (prev == null) return;
    final feedback = ref.read(feedbackProvider);
    if (next.clearEvent != prev.clearEvent && next.lastClear != null) {
      feedback.clear(next.lastClear!.cascades);
    } else if (next.lockCount != prev.lockCount) {
      feedback.lock();
    }
    if (next.level > prev.level) feedback.levelUp();
    if (next.isGameOver && !prev.isGameOver) feedback.gameOver();
    if (prev.status != next.status && next.status == GameStatus.playing) _focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final game = ref.watch(gameControllerProvider);
    final settings = ref.watch(settingsControllerProvider);
    final strings = ref.watch(stringsProvider);
    final animate = settings.showAnimations && !MediaQuery.disableAnimationsOf(context);
    ref.listen(gameControllerProvider, _listenFeedback);

    final board = Stack(
      children: [
        BoardView(state: game, showGhost: settings.showGhostPiece, animate: animate),
        if (game.isPaused)
          PauseOverlay(
            strings: strings,
            onResume: _game.togglePause,
            onRestart: _game.restartGame,
            onMenu: _menu,
          ),
        if (game.isGameOver)
          GameOverOverlay(state: game, strings: strings, onPlayAgain: _game.restartGame, onMenu: _menu),
      ],
    );

    return Scaffold(
      body: Focus(
        focusNode: _focus,
        autofocus: true,
        onKeyEvent: _onKey,
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= GameScreen.wideBreakpoint && constraints.maxHeight >= 560;
              return wide
                  ? _cockpit(game, settings, strings, board, constraints)
                  : _mobile(game, settings, strings, board, constraints);
            },
          ),
        ),
      ),
    );
  }

  Widget _gestures(Widget child, GameSettings settings, double cell) {
    final threshold = cell * (1.6 - settings.touchSensitivity * 1.1);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _rotate(),
      onPanStart: (_) {
        _drag = Offset.zero;
        _dragSoft = false;
      },
      onPanUpdate: (details) {
        _drag += details.delta;
        while (_drag.dx.abs() >= threshold) {
          if (_drag.dx > 0) {
            _game.moveRight();
            _drag = _drag.translate(-threshold, 0);
          } else {
            _game.moveLeft();
            _drag = _drag.translate(threshold, 0);
          }
        }
        while (_drag.dy >= threshold * 1.2) {
          _dragSoft = true;
          _game.softDropStep();
          _drag = _drag.translate(0, -threshold * 1.2);
        }
      },
      onPanEnd: (details) {
        final v = details.velocity.pixelsPerSecond;
        if (v.dy > 1400 && v.dy.abs() > v.dx.abs() * 1.5 && !_dragSoft) {
          _game.hardDrop();
        } else if (v.dy < -900 && v.dy.abs() > v.dx.abs() * 1.5) {
          _hold();
        }
      },
      child: child,
    );
  }

  Widget _cockpit(GameState game, GameSettings settings, AppStrings strings, Widget board, BoxConstraints c) {
    final boardHeight = min(c.maxHeight - 48, (c.maxWidth - 560) * 2);
    final boardWidth = boardHeight / 2;
    final cell = boardWidth / 10;
    final preview = min(22.0, cell * 0.62);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 230,
              height: boardHeight,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 12,
                  children: [
                    Panel(label: strings.hold, child: HoldBox(piece: game.board.heldPiece, canHold: game.canHold, cellSize: preview)),
                    Panel(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 12,
                        children: [
                          StatLine(label: strings.score, value: '${game.score}', large: true),
                          Row(
                            children: [
                              Expanded(child: StatLine(label: strings.best, value: '${max(game.highScore, game.score)}', highlight: game.isNewHighScore)),
                              Expanded(child: StatLine(label: strings.level, value: '${game.level}')),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(child: StatLine(label: strings.words, value: '${game.wordsCleared}')),
                              Expanded(child: StatLine(label: strings.lines, value: '${game.linesCleared}')),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Panel(label: strings.controls, child: ControlsLegend(strings: strings, custom: settings.customControls)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 24),
            SizedBox(width: boardWidth, height: boardHeight, child: _gestures(board, settings, cell)),
            const SizedBox(width: 24),
            SizedBox(
              width: 230,
              height: boardHeight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 12,
                children: [
                  Panel(label: strings.next, child: Center(child: NextQueue(pieces: game.upcomingPieces, cellSize: preview))),
                  Expanded(
                    child: Panel(
                      label: strings.recentWords,
                      child: Expanded(
                        child: SingleChildScrollView(
                          child: RecentWordsList(words: game.recentWords, strings: strings, limit: 12),
                        ),
                      ),
                    ),
                  ),
                  _actionsRow(game, settings, strings),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionsRow(GameState game, GameSettings settings, AppStrings strings) {
    return Row(
      spacing: 8,
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: game.isGameOver ? null : _game.togglePause,
            icon: Icon(game.isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded, size: 20),
            label: Text(game.isPaused ? strings.resume : strings.pause),
          ),
        ),
        IconButton.outlined(
          tooltip: settings.soundEnabled ? strings.mute : strings.unmute,
          onPressed: _toggleMute,
          icon: Icon(settings.soundEnabled ? Icons.volume_up_rounded : Icons.volume_off_rounded),
        ),
        IconButton.outlined(
          tooltip: strings.restart,
          onPressed: _game.restartGame,
          icon: const Icon(Icons.restart_alt_rounded),
        ),
      ],
    );
  }

  Widget _mobile(GameState game, GameSettings settings, AppStrings strings, Widget board, BoxConstraints c) {
    final controlsHeight = settings.showTouchControls ? 132.0 : 0.0;
    final hudHeight = 112.0;
    final available = c.maxHeight - hudHeight - controlsHeight - 16;
    final boardWidth = min(c.maxWidth - 24, available / 2);
    final cell = boardWidth / 10;
    return Column(
      children: [
        SizedBox(
          height: hudHeight,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 4, 12, 4),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      tooltip: strings.pause,
                      onPressed: game.isGameOver ? null : _game.togglePause,
                      icon: Icon(game.isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded),
                    ),
                    const SizedBox(width: 4),
                    Expanded(child: StatLine(label: strings.score, value: '${game.score}')),
                    Expanded(child: StatLine(label: strings.best, value: '${max(game.highScore, game.score)}', highlight: game.isNewHighScore)),
                    StatLine(label: strings.level, value: '${game.level}'),
                    IconButton(
                      tooltip: settings.soundEnabled ? strings.mute : strings.unmute,
                      onPressed: _toggleMute,
                      icon: Icon(settings.soundEnabled ? Icons.volume_up_rounded : Icons.volume_off_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Expanded(
                  child: Row(
                    children: [
                      const SizedBox(width: 8),
                      SectionLabel(strings.hold),
                      GestureDetector(
                        onTap: _hold,
                        child: HoldBox(piece: game.board.heldPiece, canHold: game.canHold, cellSize: 11),
                      ),
                      const Spacer(),
                      SectionLabel(strings.next),
                      const SizedBox(width: 6),
                      NextQueue(pieces: game.upcomingPieces, cellSize: 11, count: 3, axis: Axis.horizontal),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: Center(
            child: SizedBox(width: boardWidth, height: boardWidth * 2, child: _gestures(board, settings, cell)),
          ),
        ),
        if (settings.showTouchControls) SizedBox(height: controlsHeight, child: _touchControls(strings)),
      ],
    );
  }

  Widget _touchControls(AppStrings strings) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 10,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              PressButton(icon: Icons.swap_vert_rounded, label: strings.actionLabel('hold'), size: 48, onTap: _hold),
              PressButton(icon: Icons.rotate_left_rounded, label: strings.actionLabel('rotateCcw'), size: 48, onTap: () => _rotate(clockwise: false)),
              PressButton(icon: Icons.rotate_right_rounded, label: strings.actionLabel('rotateCw'), size: 48, onTap: () => _rotate(clockwise: true)),
              PressButton(icon: Icons.vertical_align_bottom_rounded, label: strings.actionLabel('hardDrop'), size: 48, accent: true, onTap: _game.hardDrop),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              PressButton(icon: Icons.chevron_left_rounded, label: strings.actionLabel('moveLeft'), onTap: _game.moveLeft),
              PressButton(
                icon: Icons.keyboard_arrow_down_rounded,
                label: strings.actionLabel('softDrop'),
                onPressStart: _game.startSoftDrop,
                onPressEnd: _game.endSoftDrop,
              ),
              PressButton(icon: Icons.chevron_right_rounded, label: strings.actionLabel('moveRight'), onTap: _game.moveRight),
            ],
          ),
        ],
      ),
    );
  }
}

