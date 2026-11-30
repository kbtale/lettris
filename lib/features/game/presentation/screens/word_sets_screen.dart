import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/l10n/app_strings.dart';
import '../../domain/services/dictionary_service.dart';

class WordSetsScreen extends ConsumerWidget {
  const WordSetsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(wordSetsProvider);
    final controller = ref.read(wordSetsProvider.notifier);
    final s = ref.watch(stringsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(s.wordSets)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showDialog<void>(context: context, builder: (_) => const _CreateWordSetDialog()),
        icon: const Icon(Icons.add),
        label: Text(s.newSet),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        itemCount: state.sets.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final set = state.sets[index];
          final active = set.id == state.activeId;
          return Card(
            child: ListTile(
              onTap: () => controller.select(set.id),
              leading: Icon(active ? Icons.radio_button_checked : Icons.radio_button_off),
              title: Text(set.name),
              subtitle: Text(set.isOfficial ? '${s.officialSet} · ${s.wordCount(set.words.length)}' : s.wordCount(set.words.length)),
              trailing: set.isOfficial
                  ? null
                  : IconButton(
                      tooltip: s.delete,
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => controller.delete(set.id),
                    ),
            ),
          );
        },
      ),
    );
  }
}

class _CreateWordSetDialog extends ConsumerStatefulWidget {
  const _CreateWordSetDialog();

  @override
  ConsumerState<_CreateWordSetDialog> createState() => _CreateWordSetDialogState();
}

class _CreateWordSetDialogState extends ConsumerState<_CreateWordSetDialog> {
  final _name = TextEditingController();
  final _words = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _words.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final s = ref.read(stringsProvider);
    final words = _words.text.split(RegExp(r'[\s,;]+'));
    if (_name.text.trim().isEmpty) {
      setState(() => _error = s.nameRequired);
      return;
    }
    if (DictionaryService.sanitizeWords(words).isEmpty) {
      setState(() => _error = s.wordsRequired);
      return;
    }
    final navigator = Navigator.of(context);
    await ref.read(wordSetsProvider.notifier).add(_name.text, words);
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    return AlertDialog(
      title: Text(s.newWordSet),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(controller: _name, decoration: InputDecoration(labelText: s.name)),
          const SizedBox(height: 12),
          TextField(
            controller: _words,
            maxLines: 5,
            decoration: InputDecoration(labelText: s.words, hintText: s.wordsHint),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(s.cancel)),
        FilledButton(onPressed: _save, child: Text(s.create)),
      ],
    );
  }
}
