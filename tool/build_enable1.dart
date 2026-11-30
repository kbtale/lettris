import 'dart:convert';
import 'dart:io';

const sourceUrl = 'https://raw.githubusercontent.com/dolph/dictionary/master/enable1.txt';
const outputPath = 'assets/dictionary.txt';
const minLength = 3;
const maxLength = 10;

final _lowercaseWord = RegExp(r'^[a-z]+$');

Future<void> main(List<String> args) async {
  final raw = args.isNotEmpty ? await File(args.first).readAsString() : await _download(sourceUrl);
  final words = filterWords(const LineSplitter().convert(raw));
  await File(outputPath).writeAsString('${words.join('\n')}\n');
  stdout.writeln('Wrote ${words.length} words to $outputPath');
}

List<String> filterWords(Iterable<String> lines) {
  final words = <String>{
    for (final line in lines)
      if (_isPlayable(line.trim())) line.trim(),
  };
  return words.toList()..sort();
}

bool _isPlayable(String word) {
  return word.length >= minLength && word.length <= maxLength && _lowercaseWord.hasMatch(word);
}

Future<String> _download(String url) async {
  final client = HttpClient();
  try {
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    if (response.statusCode != HttpStatus.ok) {
      throw HttpException('Download failed with status ${response.statusCode}', uri: Uri.parse(url));
    }
    return await response.transform(utf8.decoder).join();
  } finally {
    client.close();
  }
}
