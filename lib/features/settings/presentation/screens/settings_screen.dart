import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../game/presentation/controllers/key_bindings.dart';
import '../../../game/presentation/widgets/game_panels.dart';
import '../../domain/models/game_settings.dart';
import '../controllers/settings_controller.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsControllerProvider);
    final controller = ref.read(settingsControllerProvider.notifier);
    final s = ref.watch(stringsProvider);

    Widget toggle(String title, bool value, GameSettings Function(GameSettings, bool) apply) {
      return SwitchListTile(
        title: Text(title),
        value: value,
        onChanged: (v) => controller.update((current) => apply(current, v)),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(s.settings)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              _Section(
                label: s.gameplay,
                children: [
                  ListTile(
                    title: Text(s.minWordLength),
                    trailing: SegmentedButton<int>(
                      showSelectedIcon: false,
                      segments: const [
                        ButtonSegment(value: 3, label: Text('3')),
                        ButtonSegment(value: 4, label: Text('4')),
                        ButtonSegment(value: 5, label: Text('5')),
                      ],
                      selected: {settings.minWordLength.clamp(3, 5)},
                      onSelectionChanged: (v) => controller.update((c) => c.copyWith(minWordLength: v.first)),
                    ),
                  ),
                  toggle(s.horizontalWords, settings.allowHorizontalWords, (c, v) => c.copyWith(allowHorizontalWords: v)),
                  toggle(s.verticalWords, settings.allowVerticalWords, (c, v) => c.copyWith(allowVerticalWords: v)),
                ],
              ),
              _Section(
                label: s.feel,
                children: [
                  toggle(s.ghostPiece, settings.showGhostPiece, (c, v) => c.copyWith(showGhostPiece: v)),
                  toggle(s.animations, settings.showAnimations, (c, v) => c.copyWith(showAnimations: v)),
                  toggle(s.sound, settings.soundEnabled, (c, v) => c.copyWith(soundEnabled: v)),
                  toggle(s.haptics, settings.hapticsEnabled, (c, v) => c.copyWith(hapticsEnabled: v)),
                  toggle(s.touchControls, settings.showTouchControls, (c, v) => c.copyWith(showTouchControls: v)),
                  ListTile(
                    title: Text(s.rotation),
                    trailing: SegmentedButton<RotationDirection>(
                      showSelectedIcon: false,
                      segments: [
                        ButtonSegment(value: RotationDirection.clockwise, label: Text(s.clockwise)),
                        ButtonSegment(value: RotationDirection.counterClockwise, label: Text(s.counterClockwise)),
                      ],
                      selected: {settings.rotationDirection},
                      onSelectionChanged: (v) => controller.update((c) => c.copyWith(rotationDirection: v.first)),
                    ),
                  ),
                  ListTile(
                    title: Text(s.touchSensitivity),
                    subtitle: Slider(
                      value: settings.touchSensitivity.clamp(0.0, 1.0),
                      divisions: 10,
                      label: '${(settings.touchSensitivity * 100).round()}%',
                      onChanged: (v) => controller.update((c) => c.copyWith(touchSensitivity: v)),
                    ),
                  ),
                ],
              ),
              _Section(
                label: s.languageLabel,
                children: [
                  ListTile(
                    title: Text(s.languageLabel),
                    trailing: SegmentedButton<String>(
                      showSelectedIcon: false,
                      segments: const [
                        ButtonSegment(value: 'en', label: Text('English')),
                        ButtonSegment(value: 'es', label: Text('Español')),
                      ],
                      selected: {settings.language},
                      onSelectionChanged: (v) => controller.update((c) => c.copyWith(language: v.first)),
                    ),
                  ),
                ],
              ),
              _Section(
                label: s.controls,
                children: [
                  for (final action in GameAction.values)
                    ListTile(
                      title: Text(s.actionLabel(action.name)),
                      trailing: KeyCap(KeyBindings.describe(action, settings.customControls)),
                      onTap: () => _rebind(context, ref, action, s),
                    ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: OutlinedButton.icon(
                        onPressed: controller.resetControls,
                        icon: const Icon(Icons.restart_alt_rounded, size: 18),
                        label: Text(s.resetControls),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _rebind(BuildContext context, WidgetRef ref, GameAction action, AppStrings s) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => Focus(
        autofocus: true,
        onKeyEvent: (node, event) {
          if (event is! KeyDownEvent) return KeyEventResult.handled;
          ref.read(settingsControllerProvider.notifier).setControl(action.name, '${event.logicalKey.keyId}');
          Navigator.of(dialogContext).pop();
          return KeyEventResult.handled;
        },
        child: AlertDialog(
          title: Text(s.actionLabel(action.name)),
          content: Row(
            children: [
              const Icon(Icons.keyboard_rounded, color: Palette.accent),
              const SizedBox(width: 12),
              Text(s.pressAKey),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: Text(s.cancel)),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.label, required this.children});

  final String label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: const EdgeInsets.only(left: 4, bottom: 8), child: SectionLabel(label)),
          Card(child: Column(children: children)),
        ],
      ),
    );
  }
}
