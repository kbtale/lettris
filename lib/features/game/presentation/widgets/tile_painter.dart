import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/models/piece.dart';
import '../../domain/models/scoring_system.dart';

enum TileStyle { locked, active, ghost }

class TilePainterKit {
  final Map<String, TextPainter> _cache = {};

  TextPainter _text(String text, double size, Color color, FontWeight weight) {
    final key = '$text|${size.toStringAsFixed(1)}|${color.toARGB32()}|${weight.value}';
    return _cache.putIfAbsent(key, () {
      if (_cache.length > 600) _cache.clear();
      return TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(color: color, fontSize: size, fontWeight: weight, height: 1),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
    });
  }

  void paint(Canvas canvas, Rect rect, String letter, Color accent, TileStyle style) {
    final inset = rect.deflate(rect.width * 0.06);
    final radius = Radius.circular(rect.width * 0.18);
    final rrect = RRect.fromRectAndRadius(inset, radius);

    if (style == TileStyle.ghost) {
      canvas.drawRRect(
        rrect.deflate(1),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6
          ..color = accent.withValues(alpha: 0.75),
      );
      canvas.drawRRect(rrect.deflate(1), Paint()..color = accent.withValues(alpha: 0.10));
      return;
    }

    final wildcard = letter == Piece.wildcard;
    final Color face;
    final Color edge;
    final Color ink;
    if (wildcard) {
      face = Palette.accent;
      edge = const Color(0xFFB7801F);
      ink = Palette.accentInk;
    } else if (style == TileStyle.locked) {
      face = Palette.ivory;
      edge = Color.lerp(accent, Palette.ivoryShade, 0.15)!;
      ink = Palette.tileInk;
    } else {
      face = accent;
      edge = Color.lerp(accent, Colors.black, 0.35)!;
      ink = Colors.white;
    }

    if (wildcard) {
      canvas.drawRRect(
        rrect.inflate(rect.width * 0.04),
        Paint()
          ..color = Palette.accent.withValues(alpha: 0.35)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, rect.width * 0.18),
      );
    }

    canvas.drawRRect(rrect, Paint()..color = edge);
    final faceRect = RRect.fromRectAndCorners(
      Rect.fromLTRB(inset.left, inset.top, inset.right, inset.bottom - rect.height * 0.09),
      topLeft: radius,
      topRight: radius,
      bottomLeft: radius,
      bottomRight: radius,
    );
    canvas.drawRRect(
      faceRect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color.lerp(face, Colors.white, 0.18)!, face],
        ).createShader(faceRect.outerRect),
    );
    canvas.drawLine(
      faceRect.outerRect.topLeft + Offset(radius.x, 1),
      faceRect.outerRect.topRight + Offset(-radius.x, 1),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.45)
        ..strokeWidth = 1,
    );

    final glyph = _text(letter == Piece.wildcard ? '\u2605' : letter, rect.width * 0.5, ink, FontWeight.w800);
    final center = faceRect.outerRect.center;
    glyph.paint(canvas, Offset(center.dx - glyph.width / 2 - rect.width * 0.04, center.dy - glyph.height / 2));

    final value = ScoringSystem.tileValue(letter);
    if (value > 0 && rect.width >= 18) {
      final sub = _text('$value', rect.width * 0.22, ink.withValues(alpha: 0.85), FontWeight.w700);
      sub.paint(
        canvas,
        Offset(faceRect.outerRect.right - sub.width - rect.width * 0.1, faceRect.outerRect.bottom - sub.height - rect.width * 0.06),
      );
    }
  }
}

class PiecePreview extends StatelessWidget {
  const PiecePreview({super.key, required this.piece, required this.cellSize, this.dimmed = false});

  final Piece? piece;
  final double cellSize;
  final bool dimmed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: cellSize * 4,
      height: cellSize * 2.4,
      child: piece == null
          ? null
          : Opacity(
              opacity: dimmed ? 0.4 : 1,
              child: CustomPaint(painter: _PiecePreviewPainter(piece!, cellSize)),
            ),
    );
  }
}

class _PiecePreviewPainter extends CustomPainter {
  _PiecePreviewPainter(this.piece, this.cellSize);

  final Piece piece;
  final double cellSize;
  static final _kit = TilePainterKit();

  @override
  void paint(Canvas canvas, Size size) {
    final cells = [
      for (var r = 0; r < piece.shape.length; r++)
        for (var c = 0; c < piece.shape[r].length; c++)
          if (piece.shape[r][c]) (r, c, piece.letters[r][c]),
    ];
    if (cells.isEmpty) return;
    final minR = cells.map((e) => e.$1).reduce((a, b) => a < b ? a : b);
    final maxR = cells.map((e) => e.$1).reduce((a, b) => a > b ? a : b);
    final minC = cells.map((e) => e.$2).reduce((a, b) => a < b ? a : b);
    final maxC = cells.map((e) => e.$2).reduce((a, b) => a > b ? a : b);
    final w = (maxC - minC + 1) * cellSize;
    final h = (maxR - minR + 1) * cellSize;
    final origin = Offset((size.width - w) / 2, (size.height - h) / 2);
    for (final (r, c, letter) in cells) {
      final rect = Rect.fromLTWH(origin.dx + (c - minC) * cellSize, origin.dy + (r - minR) * cellSize, cellSize, cellSize);
      _kit.paint(canvas, rect, letter, piece.color, TileStyle.active);
    }
  }

  @override
  bool shouldRepaint(_PiecePreviewPainter old) => old.piece != piece || old.cellSize != cellSize;
}
