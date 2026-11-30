import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../achievements/presentation/screens/achievements_screen.dart';
import '../../../game/domain/services/dictionary_service.dart';
import '../../../game/presentation/controllers/game_controller.dart';
import '../../../game/presentation/screens/game_screen.dart';
import '../../../game/presentation/screens/word_sets_screen.dart';
import '../../../game/presentation/widgets/tile_painter.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../../settings/presentation/screens/settings_screen.dart';
import '../../../tutorial/presentation/screens/tutorial_screen.dart';

final storedHighScoreProvider = FutureProvider.autoDispose<int>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getInt(GameController.highScoreKey) ?? 0;
});

class MainMenuScreen extends ConsumerWidget {
  const MainMenuScreen({super.key});

  Future<void> _open(BuildContext context, WidgetRef ref, Widget screen) async {
    await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
    ref.invalidate(storedHighScoreProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = ref.watch(stringsProvider);
    final ready = ref.watch(dictionaryReadyProvider);
    final best = ref.watch(storedHighScoreProvider).value ?? 0;
    final language = ref.watch(settingsControllerProvider.select((s) => s.language));

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Wordmark(),
                  const SizedBox(height: 16),
                  Text(
                    strings.tagline,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Palette.inkMuted, fontSize: 15, height: 1.4),
                  ),
                  const SizedBox(height: 28),
                  if (best > 0) ...[
                    Center(
                      child: Text(
                        '${strings.best}  $best',
                        style: const TextStyle(
                          color: Palette.accent,
                          fontWeight: FontWeight.w700,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  FilledButton.icon(
                    autofocus: true,
                    onPressed: ready.isLoading ? null : () => _open(context, ref, const GameScreen()),
                    icon: ready.isLoading
                        ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.play_arrow_rounded),
                    label: Text(ready.isLoading ? strings.loading : strings.play),
                  ),
                  const SizedBox(height: 10),
                  _MenuLink(icon: Icons.school_outlined, label: strings.tutorial, onTap: () => _open(context, ref, const TutorialScreen())),
                  _MenuLink(icon: Icons.menu_book_outlined, label: strings.wordSets, onTap: () => _open(context, ref, const WordSetsScreen())),
                  _MenuLink(icon: Icons.emoji_events_outlined, label: strings.achievements, onTap: () => _open(context, ref, const AchievementsScreen())),
                  _MenuLink(icon: Icons.tune_rounded, label: strings.settings, onTap: () => _open(context, ref, const SettingsScreen())),
                  const SizedBox(height: 20),
                  Center(
                    child: SegmentedButton<String>(
                      showSelectedIcon: false,
                      segments: const [
                        ButtonSegment(value: 'en', label: Text('EN')),
                        ButtonSegment(value: 'es', label: Text('ES')),
                      ],
                      selected: {language},
                      onSelectionChanged: (value) => ref
                          .read(settingsControllerProvider.notifier)
                          .update((s) => s.copyWith(language: value.first)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuLink extends StatelessWidget {
  const _MenuLink({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(alignment: Alignment.centerLeft),
        child: Row(
          children: [
            Icon(icon, size: 20, color: Palette.inkMuted),
            const SizedBox(width: 12),
            Expanded(child: Text(label)),
            const Icon(Icons.chevron_right_rounded, size: 20, color: Palette.inkFaint),
          ],
        ),
      ),
    );
  }
}

class Wordmark extends StatelessWidget {
  const Wordmark({super.key});

  static const _colors = [
    Color(0xFFB91C1C),
    Color(0xFFC2410C),
    Color(0xFFA16207),
    Color(0xFF15803D),
    Color(0xFF0E7490),
    Color(0xFF1D4ED8),
    Color(0xFF7E22CE),
  ];

  @override
  Widget build(BuildContext context) {
    const word = 'LETTRIS';
    return Semantics(
      header: true,
      label: 'Lettris',
      child: ExcludeSemantics(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final size = (constraints.maxWidth / word.length).clamp(28.0, 50.0);
            return SizedBox(
              height: size * 1.1,
              child: CustomPaint(
                painter: _WordmarkPainter(word, size, _colors),
                size: Size(constraints.maxWidth, size * 1.1),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _WordmarkPainter extends CustomPainter {
  _WordmarkPainter(this.word, this.cell, this.colors);

  final String word;
  final double cell;
  final List<Color> colors;
  static final _kit = TilePainterKit();

  @override
  void paint(Canvas canvas, Size size) {
    final start = (size.width - cell * word.length) / 2;
    for (var i = 0; i < word.length; i++) {
      final lift = i.isEven ? 0.0 : cell * 0.08;
      _kit.paint(canvas, Rect.fromLTWH(start + i * cell, lift, cell, cell), word[i], colors[i % colors.length], TileStyle.active);
    }
  }

  @override
  bool shouldRepaint(_WordmarkPainter old) => old.cell != cell || old.word != word;
}
