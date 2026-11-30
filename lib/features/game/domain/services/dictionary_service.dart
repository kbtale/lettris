import 'dart:collection';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final dictionaryServiceProvider = Provider<DictionaryService>((ref) => DictionaryService());

final dictionaryReadyProvider = FutureProvider<void>((ref) => ref.watch(dictionaryServiceProvider).initialize());

final wordSetsProvider = NotifierProvider<WordSetsController, WordSetsState>(WordSetsController.new);

class WordSet {
  const WordSet({
    required this.id,
    required this.name,
    required this.description,
    required this.isOfficial,
    required this.words,
  });

  final String id;
  final String name;
  final String description;
  final bool isOfficial;
  final Set<String> words;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'words': words.toList()..sort(),
      };

  factory WordSet.fromJson(Map<String, dynamic> json) => WordSet(
        id: json['id'] as String,
        name: json['name'] as String,
        description: (json['description'] as String?) ?? '',
        isOfficial: false,
        words: HashSet<String>.of((json['words'] as List).cast<String>()),
      );
}

class DictionaryService {
  DictionaryService({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  static const officialId = 'enable1_en';
  static const officialAsset = 'assets/dictionary.txt';
  static const customSetsKey = 'custom_word_sets';
  static const activeSetKey = 'active_word_set';
  static const legacyCacheKey = 'word_sets';
  static const minWordLength = 3;
  static const maxWordLength = 10;
  static const maxWildcards = 3;
  static const _alphabet = 'abcdefghijklmnopqrstuvwxyz';
  static final _playable = RegExp(r'^[a-z]+$');

  final AssetBundle _bundle;
  WordSet _official = WordSet(
    id: officialId,
    name: 'English (ENABLE1)',
    description: 'Public-domain tournament word list',
    isOfficial: true,
    words: HashSet<String>(),
  );
  final Map<String, WordSet> _custom = {};
  String _activeId = officialId;
  Future<void>? _loading;

  int get officialWordCount => _official.words.length;
  List<WordSet> get wordSets => [_official, ..._custom.values];
  String get activeWordSetId => _activeId;
  WordSet get activeWordSet => _custom[_activeId] ?? _official;

  Future<void> initialize() => _loading ??= _load();

  Future<void> _load() async {
    final raw = await _bundle.loadString(officialAsset, cache: false);
    _official = WordSet(
      id: officialId,
      name: _official.name,
      description: _official.description,
      isOfficial: true,
      words: HashSet<String>.of(const LineSplitter().convert(raw).map((w) => w.trim()).where((w) => w.isNotEmpty)),
    );

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(legacyCacheKey);
    final stored = prefs.getString(customSetsKey);
    if (stored != null) {
      try {
        for (final item in jsonDecode(stored) as List) {
          final set = WordSet.fromJson(Map<String, dynamic>.from(item as Map));
          _custom[set.id] = set;
        }
      } on Object {
        await prefs.remove(customSetsKey);
      }
    }
    final active = prefs.getString(activeSetKey);
    _activeId = active != null && (_custom.containsKey(active) || active == officialId) ? active : officialId;
  }

  static Set<String> sanitizeWords(Iterable<String> words) {
    return {
      for (final word in words.map((w) => w.trim().toLowerCase()))
        if (word.length >= minWordLength && word.length <= maxWordLength && _playable.hasMatch(word)) word,
    };
  }

  bool isValidWord(String word) {
    final candidate = word.toLowerCase();
    if (candidate.length < minWordLength || candidate.length > maxWordLength) return false;
    final words = activeWordSet.words;
    if (!candidate.contains('*')) return words.contains(candidate);
    if ('*'.allMatches(candidate).length > maxWildcards) return false;
    return _matchWildcards(candidate, words);
  }

  bool _matchWildcards(String pattern, Set<String> words) {
    final index = pattern.indexOf('*');
    if (index < 0) return words.contains(pattern);
    for (final letter in _alphabet.split('')) {
      if (_matchWildcards(pattern.replaceRange(index, index + 1, letter), words)) return true;
    }
    return false;
  }

  Future<WordSet> addCustomWordSet(String name, Iterable<String> words, {String description = ''}) async {
    final trimmed = name.trim();
    final clean = sanitizeWords(words);
    if (trimmed.isEmpty) throw ArgumentError.value(name, 'name', 'Name is required');
    if (clean.isEmpty) throw ArgumentError.value(words, 'words', 'At least one 3 to 10 letter word is required');
    final set = WordSet(
      id: 'custom_${DateTime.now().microsecondsSinceEpoch}',
      name: trimmed,
      description: description.trim(),
      isOfficial: false,
      words: HashSet<String>.of(clean),
    );
    _custom[set.id] = set;
    await _persistCustom();
    return set;
  }

  Future<void> deleteWordSet(String id) async {
    if (_custom.remove(id) == null) return;
    await _persistCustom();
    if (_activeId == id) await setActiveWordSet(officialId);
  }

  Future<void> setActiveWordSet(String id) async {
    if (id != officialId && !_custom.containsKey(id)) return;
    _activeId = id;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(activeSetKey, id);
  }

  Future<void> _persistCustom() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(customSetsKey, jsonEncode([for (final set in _custom.values) set.toJson()]));
  }
}

class WordSetsState {
  const WordSetsState({required this.sets, required this.activeId});

  final List<WordSet> sets;
  final String activeId;
}

class WordSetsController extends Notifier<WordSetsState> {
  DictionaryService get _service => ref.read(dictionaryServiceProvider);

  @override
  WordSetsState build() {
    final service = ref.watch(dictionaryServiceProvider);
    ref.watch(dictionaryReadyProvider);
    return WordSetsState(sets: service.wordSets, activeId: service.activeWordSetId);
  }

  void _refresh() {
    state = WordSetsState(sets: _service.wordSets, activeId: _service.activeWordSetId);
  }

  Future<WordSet> add(String name, Iterable<String> words) async {
    final set = await _service.addCustomWordSet(name, words);
    _refresh();
    return set;
  }

  Future<void> select(String id) async {
    await _service.setActiveWordSet(id);
    _refresh();
  }

  Future<void> delete(String id) async {
    await _service.deleteWordSet(id);
    _refresh();
  }
}
