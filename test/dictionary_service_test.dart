import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lettris/features/game/domain/services/dictionary_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late DictionaryService service;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    service = DictionaryService();
    await service.initialize();
  });

  test('loads the bundled ENABLE1 word list', () {
    expect(service.officialWordCount, greaterThan(80000));
    expect(service.activeWordSet.id, DictionaryService.officialId);
  });

  test('accepts common 3 to 10 letter words in any case', () {
    for (final word in ['cat', 'word', 'flame', 'stone', 'puzzle', 'algorithm', 'QUIZ', 'Jazz']) {
      expect(service.isValidWord(word), true, reason: word);
    }
  });

  test('rejects short words, long words and gibberish', () {
    for (final word in ['a', 'at', 'qwert', 'zzzz', 'xqzv', 'abcdefghijk', '']) {
      expect(service.isValidWord(word), false, reason: word);
    }
  });

  test('wildcards match any letter', () {
    expect(service.isValidWord('c*t'), true);
    expect(service.isValidWord('*lame'), true);
    expect(service.isValidWord('st**e'), true);
    expect(service.isValidWord('q*q'), false);
    expect(service.isValidWord('***'), true);
  });

  test('never writes official words to SharedPreferences', () async {
    final prefs = await SharedPreferences.getInstance();
    await service.setActiveWordSet(DictionaryService.officialId);
    final stored = prefs.getKeys().map((k) => '${prefs.get(k)}').join();
    expect(stored.length, lessThan(200));
    expect(stored.contains('algorithm'), false);
  });

  test('removes the legacy cached dictionary', () async {
    SharedPreferences.setMockInitialValues({'word_sets': '[{"id":"default_en","words":["calif"]}]'});
    final fresh = DictionaryService();
    await fresh.initialize();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.containsKey('word_sets'), false);
    expect(fresh.officialWordCount, greaterThan(80000));
  });

  test('custom word sets persist, validate input and can be deleted', () async {
    final set = await service.addCustomWordSet('Pets', ['Dog', 'cat', 'x', 'b4d', 'hamster']);
    expect(set.words, {'dog', 'cat', 'hamster'});
    await service.setActiveWordSet(set.id);
    expect(service.isValidWord('dog'), true);
    expect(service.isValidWord('flame'), false);

    final reloaded = DictionaryService();
    await reloaded.initialize();
    expect(reloaded.activeWordSet.name, 'Pets');
    expect(reloaded.isValidWord('hamster'), true);

    await reloaded.deleteWordSet(set.id);
    expect(reloaded.activeWordSet.id, DictionaryService.officialId);
    expect(reloaded.wordSets.where((s) => !s.isOfficial), isEmpty);
    await expectLater(reloaded.addCustomWordSet(' ', ['dog']), throwsArgumentError);
    await expectLater(reloaded.addCustomWordSet('Empty', ['x']), throwsArgumentError);
  });

  test('word sets provider reacts to changes', () async {
    final container = ProviderContainer(
      overrides: [dictionaryServiceProvider.overrideWithValue(service)],
    );
    addTearDown(container.dispose);
    expect(container.read(wordSetsProvider).sets.length, 1);
    final set = await container.read(wordSetsProvider.notifier).add('Mine', ['tree', 'leaf']);
    expect(container.read(wordSetsProvider).sets.length, 2);
    await container.read(wordSetsProvider.notifier).select(set.id);
    expect(container.read(wordSetsProvider).activeId, set.id);
    await container.read(wordSetsProvider.notifier).delete(set.id);
    expect(container.read(wordSetsProvider).sets.length, 1);
  });
}
