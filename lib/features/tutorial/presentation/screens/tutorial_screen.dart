import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../game/presentation/widgets/game_panels.dart';

class TutorialScreen extends ConsumerStatefulWidget {
  const TutorialScreen({super.key});

  @override
  ConsumerState<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends ConsumerState<TutorialScreen> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final pages = s.tutorialPages;
    final (title, body) = pages[_page];
    final last = _page == pages.length - 1;

    return Scaffold(
      appBar: AppBar(title: Text(s.tutorial)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionLabel('${_page + 1} / ${pages.length}'),
                  const SizedBox(height: 12),
                  Text(title, style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 12),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Text(body, style: const TextStyle(fontSize: 16, height: 1.55, color: Palette.inkMuted)),
                    ),
                  ),
                  Row(
                    children: [
                      for (var i = 0; i < pages.length; i++)
                        Container(
                          width: i == _page ? 20 : 8,
                          height: 8,
                          margin: const EdgeInsets.only(right: 6),
                          decoration: BoxDecoration(
                            color: i == _page ? Palette.accent : Palette.line,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      const Spacer(),
                      if (_page > 0)
                        TextButton(onPressed: () => setState(() => _page--), child: Text(s.back)),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: last ? () => Navigator.of(context).maybePop() : () => setState(() => _page++),
                        child: Text(last ? s.play : s.next),
                      ),
                    ],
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
