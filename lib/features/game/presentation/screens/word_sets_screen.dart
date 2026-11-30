import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/services/dictionary_service.dart';

class WordSetsScreen extends ConsumerWidget {
  const WordSetsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(wordSetsProvider);
    final controller = ref.read(wordSetsProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Word Sets')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showDialog<void>(context: context, builder: (_) => const _CreateWordSetDialog()),
        icon: const Icon(Icons.add),
        label: const Text('New set'),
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
              subtitle: Text('${set.words.length} words${set.description.isEmpty ? '' : ' · ${set.description}'}'),
              trailing: set.isOfficial
                  ? null
                  : IconButton(
                      tooltip: 'Delete',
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
    final words = _words.text.split(RegExp(r'[\s,;]+'));
    if (_name.text.trim().isEmpty) {
      setState(() => _error = 'Give the set a name.');
      return;
    }
    if (DictionaryService.sanitizeWords(words).isEmpty) {
      setState(() => _error = 'Add at least one word with 3 to 10 letters.');
      return;
    }
    final navigator = Navigator.of(context);
    await ref.read(wordSetsProvider.notifier).add(_name.text, words);
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New word set'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(controller: _name, decoration: const InputDecoration(labelText: 'Name')),
          const SizedBox(height: 12),
          TextField(
            controller: _words,
            maxLines: 5,
            decoration: const InputDecoration(labelText: 'Words', hintText: 'Separate with spaces or commas'),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(onPressed: _save, child: const Text('Create')),
      ],
    );
  }
}
