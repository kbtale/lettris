import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/models/game_results.dart';
import '../../domain/models/piece.dart';
import '../controllers/key_bindings.dart';
import 'tile_painter.dart';

class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text.toUpperCase(), style: Theme.of(context).textTheme.labelSmall);
  }
}

class Panel extends StatelessWidget {
  const Panel({super.key, required this.child, this.label, this.padding = const EdgeInsets.all(14)});

  final Widget child;
  final String? label;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Palette.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Palette.line),
      ),
      child: Padding(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (label != null) ...[SectionLabel(label!), const SizedBox(height: 10)],
            child,
          ],
        ),
      ),
    );
  }
}

class StatLine extends StatelessWidget {
  const StatLine({super.key, required this.label, required this.value, this.large = false, this.highlight = false});

  final String label;
  final String value;
  final bool large;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(label),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: large ? 30 : 18,
            fontWeight: FontWeight.w800,
            color: highlight ? Palette.accent : Palette.ink,
            fontFeatures: const [FontFeature.tabularFigures()],
            height: 1.1,
          ),
        ),
      ],
    );
  }
}

class HoldBox extends StatelessWidget {
  const HoldBox({super.key, required this.piece, required this.canHold, required this.cellSize});

  final Piece? piece;
  final bool canHold;
  final double cellSize;

  @override
  Widget build(BuildContext context) {
    return Center(child: PiecePreview(piece: piece, cellSize: cellSize, dimmed: !canHold));
  }
}

class NextQueue extends StatelessWidget {
  const NextQueue({super.key, required this.pieces, required this.cellSize, this.count = 5, this.axis = Axis.vertical});

  final List<Piece> pieces;
  final double cellSize;
  final int count;
  final Axis axis;

  @override
  Widget build(BuildContext context) {
    final items = [
      for (var i = 0; i < pieces.length && i < count; i++)
        PiecePreview(piece: pieces[i], cellSize: i == 0 ? cellSize : cellSize * 0.78),
    ];
    return Flex(
      direction: axis,
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: items,
    );
  }
}

class RecentWordsList extends StatelessWidget {
  const RecentWordsList({super.key, required this.words, required this.strings, this.limit = 8});

  final List<ClearedWord> words;
  final AppStrings strings;
  final int limit;

  @override
  Widget build(BuildContext context) {
    if (words.isEmpty) {
      return Text(strings.noWordsYet, style: const TextStyle(color: Palette.inkMuted, fontSize: 13, height: 1.4));
    }
    return Column(
      spacing: 6,
      children: [
        for (final word in words.take(limit))
          Row(
            children: [
              Expanded(
                child: Text(
                  word.text,
                  style: const TextStyle(fontWeight: FontWeight.w700, letterSpacing: 1.2, fontSize: 14),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (word.cascade > 1)
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: Text('x${word.cascade}', style: const TextStyle(color: Palette.accent, fontWeight: FontWeight.w700, fontSize: 12)),
                ),
              Text(
                '+${word.points}',
                style: const TextStyle(color: Palette.inkMuted, fontSize: 13, fontFeatures: [FontFeature.tabularFigures()]),
              ),
            ],
          ),
      ],
    );
  }
}

class ControlsLegend extends StatelessWidget {
  const ControlsLegend({super.key, required this.strings, required this.custom});

  final AppStrings strings;
  final Map<String, String> custom;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 6,
      children: [
        for (final action in GameAction.values)
          Row(
            children: [
              Expanded(
                child: Text(strings.actionLabel(action.name), style: const TextStyle(color: Palette.inkMuted, fontSize: 12.5)),
              ),
              KeyCap(KeyBindings.describe(action, custom)),
            ],
          ),
      ],
    );
  }
}

class KeyCap extends StatelessWidget {
  const KeyCap(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: Palette.surfaceRaised,
        borderRadius: BorderRadius.circular(6),
        border: const Border(bottom: BorderSide(color: Palette.line, width: 2)),
      ),
      child: Text(label, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: Palette.ink)),
    );
  }
}

class PressButton extends StatefulWidget {
  const PressButton({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.onPressStart,
    this.onPressEnd,
    this.size = 56,
    this.accent = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final VoidCallback? onPressStart;
  final VoidCallback? onPressEnd;
  final double size;
  final bool accent;

  @override
  State<PressButton> createState() => _PressButtonState();
}

class _PressButtonState extends State<PressButton> {
  bool _down = false;

  void _set(bool down) {
    if (_down == down) return;
    setState(() => _down = down);
    if (down) {
      widget.onPressStart?.call();
    } else {
      widget.onPressEnd?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.label,
      child: Listener(
        onPointerDown: (_) => _set(true),
        onPointerUp: (_) {
          _set(false);
          widget.onTap?.call();
        },
        onPointerCancel: (_) => _set(false),
        child: AnimatedScale(
          scale: _down ? 0.94 : 1,
          duration: const Duration(milliseconds: 90),
          curve: Curves.easeOut,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: widget.accent ? Palette.accent : Palette.surfaceRaised,
              borderRadius: BorderRadius.circular(widget.size * 0.3),
              border: Border(
                bottom: BorderSide(
                  color: widget.accent ? const Color(0xFFB7801F) : Palette.line,
                  width: _down ? 1 : 3,
                ),
              ),
            ),
            child: Icon(widget.icon, color: widget.accent ? Palette.accentInk : Palette.ink, size: widget.size * 0.45),
          ),
        ),
      ),
    );
  }
}
