import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/models/board.dart';
import '../../domain/models/game_results.dart';
import '../../domain/models/piece.dart';
import '../controllers/game_controller.dart';
import 'tile_painter.dart';

class BoardView extends StatefulWidget {
  const BoardView({
    super.key,
    required this.state,
    required this.showGhost,
    required this.animate,
  });

  final GameState state;
  final bool showGhost;
  final bool animate;

  @override
  State<BoardView> createState() => _BoardViewState();
}

class _BoardViewState extends State<BoardView> with SingleTickerProviderStateMixin {
  late final AnimationController _effect = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );
  Set<Position> _flash = const {};
  List<_Particle> _particles = const [];
  String? _callout;
  final _random = Random();

  @override
  void didUpdateWidget(BoardView old) {
    super.didUpdateWidget(old);
    if (widget.state.clearEvent != old.state.clearEvent && widget.state.lastClear != null) {
      _startEffect(widget.state.lastClear!);
    }
  }

  void _startEffect(ClearResult clear) {
    _flash = clear.clearedPositions;
    _callout = calloutFor(clear);
    _particles = widget.animate
        ? [
            for (final pos in clear.clearedPositions)
              for (var i = 0; i < 5; i++)
                _Particle(
                  row: pos.row + 0.5,
                  col: pos.col + 0.5,
                  vx: (_random.nextDouble() - 0.5) * 6,
                  vy: -_random.nextDouble() * 6 - 1,
                  size: 0.08 + _random.nextDouble() * 0.1,
                  color: i.isEven ? Palette.accent : Palette.ivory,
                ),
          ]
        : const [];
    _effect.duration = Duration(milliseconds: widget.animate ? 1100 : 700);
    _effect.forward(from: 0);
  }

  static String calloutFor(ClearResult clear) {
    final multiplier = clear.cascades > 1 ? ' x${clear.cascades}' : '';
    if (clear.words.isEmpty) return '+${clear.score} LINE$multiplier!';
    final best = clear.words.reduce((a, b) => b.points > a.points ? b : a);
    return '+${clear.score} ${best.text}$multiplier!';
  }

  @override
  void dispose() {
    _effect.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final board = widget.state.board;
    return AspectRatio(
      aspectRatio: board.cols / board.rows,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Palette.well,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Palette.line),
          boxShadow: const [BoxShadow(color: Color(0x66000000), blurRadius: 24, offset: Offset(0, 12))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(13),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final cell = constraints.maxWidth / board.cols;
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(
                      child: RepaintBoundary(
                        child: CustomPaint(
                          painter: _BoardPainter(
                            board: board,
                            ghost: widget.showGhost ? board.getShadowPiece() : null,
                          ),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: IgnorePointer(
                        child: AnimatedBuilder(
                          animation: _effect,
                          builder: (context, _) => CustomPaint(
                            painter: _EffectPainter(
                              t: _effect.value,
                              active: _effect.isAnimating,
                              flash: _flash,
                              particles: _particles,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (_callout != null)
                      Positioned.fill(
                        child: IgnorePointer(
                          child: AnimatedBuilder(
                            animation: _effect,
                            builder: (context, child) {
                              if (!_effect.isAnimating) return const SizedBox.shrink();
                              final t = _effect.value;
                              final opacity = t < 0.15 ? t / 0.15 : (t > 0.75 ? (1 - t) / 0.25 : 1.0);
                              final rise = widget.animate ? Curves.easeOutCubic.transform(t) * cell * 2 : 0.0;
                              return Align(
                                alignment: const Alignment(0, -0.2),
                                child: Transform.translate(
                                  offset: Offset(0, -rise),
                                  child: Opacity(opacity: opacity.clamp(0.0, 1.0), child: child),
                                ),
                              );
                            },
                            child: _CalloutChip(text: _callout!, fontSize: max(14, cell * 0.62)),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _CalloutChip extends StatelessWidget {
  const _CalloutChip({required this.text, required this.fontSize});

  final String text;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: fontSize * 0.7, vertical: fontSize * 0.35),
      decoration: BoxDecoration(
        color: Palette.canvas.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Palette.accent.withValues(alpha: 0.7)),
        boxShadow: [BoxShadow(color: Palette.accent.withValues(alpha: 0.25), blurRadius: 18)],
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Palette.accent,
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}

class _Particle {
  const _Particle({
    required this.row,
    required this.col,
    required this.vx,
    required this.vy,
    required this.size,
    required this.color,
  });

  final double row;
  final double col;
  final double vx;
  final double vy;
  final double size;
  final Color color;
}

class _BoardPainter extends CustomPainter {
  _BoardPainter({required this.board, required this.ghost});

  final Board board;
  final Piece? ghost;
  static final _kit = TilePainterKit();

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / board.cols;
    final gridPaint = Paint()
      ..color = Palette.line.withValues(alpha: 0.45)
      ..strokeWidth = 1;
    for (var c = 1; c < board.cols; c++) {
      canvas.drawLine(Offset(c * cell, 0), Offset(c * cell, size.height), gridPaint);
    }
    for (var r = 1; r < board.rows; r++) {
      canvas.drawLine(Offset(0, r * cell), Offset(size.width, r * cell), gridPaint);
    }

    for (var r = 0; r < board.rows; r++) {
      for (var c = 0; c < board.cols; c++) {
        final data = board.grid[r][c];
        final letter = data?.letter;
        if (letter == null) continue;
        _kit.paint(canvas, Rect.fromLTWH(c * cell, r * cell, cell, cell), letter, data!.color ?? Palette.inkFaint, TileStyle.locked);
      }
    }

    final current = board.currentPiece;
    final shadow = ghost;
    if (current != null && shadow != null && shadow.y != current.y) {
      for (final (r, c, letter) in shadow.cells) {
        _kit.paint(canvas, Rect.fromLTWH(c * cell, r * cell, cell, cell), letter, current.color, TileStyle.ghost);
      }
    }
    if (current != null) {
      for (final (r, c, letter) in current.cells) {
        _kit.paint(canvas, Rect.fromLTWH(c * cell, r * cell, cell, cell), letter, current.color, TileStyle.active);
      }
    }
  }

  @override
  bool shouldRepaint(_BoardPainter old) => old.board != board || old.ghost != ghost;
}

class _EffectPainter extends CustomPainter {
  _EffectPainter({required this.t, required this.active, required this.flash, required this.particles});

  final double t;
  final bool active;
  final Set<Position> flash;
  final List<_Particle> particles;

  @override
  void paint(Canvas canvas, Size size) {
    if (!active) return;
    final cell = size.width / 10;
    final glow = (1 - (t / 0.45)).clamp(0.0, 1.0);
    if (glow > 0) {
      final paint = Paint()
        ..color = Palette.accent.withValues(alpha: 0.55 * glow)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, cell * 0.25);
      for (final pos in flash) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(Rect.fromLTWH(pos.col * cell, pos.row * cell, cell, cell).deflate(2), Radius.circular(cell * 0.2)),
          paint,
        );
      }
    }
    final time = t * 1.1;
    for (final p in particles) {
      final x = (p.col + p.vx * time) * cell;
      final y = (p.row + p.vy * time + 9 * time * time) * cell;
      canvas.drawCircle(
        Offset(x, y),
        p.size * cell,
        Paint()..color = p.color.withValues(alpha: (1 - t).clamp(0.0, 1.0)),
      );
    }
  }

  @override
  bool shouldRepaint(_EffectPainter old) => true;
}
