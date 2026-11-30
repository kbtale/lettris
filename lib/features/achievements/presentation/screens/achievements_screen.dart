import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../game/presentation/controllers/achievement_controller.dart';

class AchievementsScreen extends ConsumerWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(achievementControllerProvider);
    final s = ref.watch(stringsProvider);
    final unlocked = progress.achievements.where((a) => a.unlocked).length;

    return Scaffold(
      appBar: AppBar(title: Text(s.achievements)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              Text(
                s.unlockedOf(unlocked, progress.achievements.length),
                style: const TextStyle(color: Palette.inkMuted),
              ),
              const SizedBox(height: 12),
              for (final a in progress.achievements)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: ListTile(
                      leading: Icon(
                        a.unlocked ? Icons.emoji_events_rounded : Icons.lock_outline_rounded,
                        color: a.unlocked ? Palette.accent : Palette.inkFaint,
                      ),
                      title: Text(
                        s.achievementTitle(a.id, a.title),
                        style: TextStyle(color: a.unlocked ? Palette.ink : Palette.inkMuted, fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(s.achievementDescription(a.id, a.description)),
                      trailing: a.unlocked
                          ? null
                          : Text(
                              '${(progress.progress[a.type] ?? 0).clamp(0, a.threshold)}/${a.threshold}',
                              style: const TextStyle(color: Palette.inkMuted, fontFeatures: [FontFeature.tabularFigures()]),
                            ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
