import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../controllers/game_controller.dart';
import 'game_panels.dart';

class _OverlayCard extends StatelessWidget {
  const _OverlayCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: ColoredBox(
        color: Palette.canvas.withValues(alpha: 0.78),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Container(
              constraints: const BoxConstraints(maxWidth: 300),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Palette.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Palette.line),
                boxShadow: const [BoxShadow(color: Color(0x88000000), blurRadius: 30, offset: Offset(0, 16))],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PauseOverlay extends StatelessWidget {
  const PauseOverlay({
    super.key,
    required this.strings,
    required this.onResume,
    required this.onRestart,
    required this.onMenu,
  });

  final AppStrings strings;
  final VoidCallback onResume;
  final VoidCallback onRestart;
  final VoidCallback onMenu;

  @override
  Widget build(BuildContext context) {
    return _OverlayCard(
      children: [
        Text(strings.paused, style: Theme.of(context).textTheme.headlineSmall, textAlign: TextAlign.center),
        const SizedBox(height: 18),
        FilledButton(autofocus: true, onPressed: onResume, child: Text(strings.resume)),
        const SizedBox(height: 8),
        OutlinedButton(onPressed: onRestart, child: Text(strings.restart)),
        const SizedBox(height: 8),
        OutlinedButton(onPressed: onMenu, child: Text(strings.mainMenu)),
      ],
    );
  }
}

class GameOverOverlay extends StatelessWidget {
  const GameOverOverlay({
    super.key,
    required this.state,
    required this.strings,
    required this.onPlayAgain,
    required this.onMenu,
  });

  final GameState state;
  final AppStrings strings;
  final VoidCallback onPlayAgain;
  final VoidCallback onMenu;

  @override
  Widget build(BuildContext context) {
    final best = state.bestWord;
    return _OverlayCard(
      children: [
        Text(strings.gameOver, style: Theme.of(context).textTheme.headlineSmall, textAlign: TextAlign.center),
        if (state.isNewHighScore) ...[
          const SizedBox(height: 10),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(color: Palette.accent, borderRadius: BorderRadius.circular(999)),
              child: Text(
                strings.newHighScore.toUpperCase(),
                style: const TextStyle(color: Palette.accentInk, fontWeight: FontWeight.w800, fontSize: 12, letterSpacing: 1),
              ),
            ),
          ),
        ],
        const SizedBox(height: 14),
        Center(child: StatLine(label: strings.score, value: '${state.score}', large: true, highlight: true)),
        const SizedBox(height: 16),
        SectionLabel(strings.matchSummary),
        const SizedBox(height: 8),
        _SummaryRow(strings.bestWord, best == null ? '-' : '${best.text}  +${best.points}'),
        _SummaryRow(strings.words, '${state.wordsCleared}'),
        _SummaryRow(strings.lines, '${state.linesCleared}'),
        _SummaryRow(strings.cascades, '${state.totalCascades}'),
        _SummaryRow(strings.level, '${state.level}'),
        const SizedBox(height: 18),
        FilledButton(autofocus: true, onPressed: onPlayAgain, child: Text(strings.playAgain)),
        const SizedBox(height: 8),
        OutlinedButton(onPressed: onMenu, child: Text(strings.mainMenu)),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(color: Palette.inkMuted))),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700, fontFeatures: [FontFeature.tabularFigures()])),
        ],
      ),
    );
  }
}
