import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

const sampleRate = 22050;

class Tone {
  const Tone(this.frequency, this.seconds, {this.endFrequency, this.volume = 0.5, this.square = false});

  final double frequency;
  final double seconds;
  final double? endFrequency;
  final double volume;
  final bool square;
}

final sounds = <String, List<Tone>>{
  'rotate': [const Tone(880, 0.035, endFrequency: 1100, volume: 0.25)],
  'hold': [const Tone(520, 0.06, endFrequency: 660, volume: 0.3)],
  'lock': [const Tone(180, 0.07, endFrequency: 90, volume: 0.55, square: true)],
  'clear': [const Tone(660, 0.07, volume: 0.4), const Tone(880, 0.07, volume: 0.4), const Tone(1320, 0.14, volume: 0.35)],
  'cascade': [
    const Tone(784, 0.06, volume: 0.4),
    const Tone(988, 0.06, volume: 0.4),
    const Tone(1175, 0.06, volume: 0.4),
    const Tone(1568, 0.16, volume: 0.35),
  ],
  'levelup': [const Tone(523, 0.09, volume: 0.4), const Tone(659, 0.09, volume: 0.4), const Tone(784, 0.09, volume: 0.4), const Tone(1047, 0.22, volume: 0.35)],
  'gameover': [const Tone(392, 0.16, volume: 0.4), const Tone(330, 0.16, volume: 0.4), const Tone(262, 0.4, endFrequency: 196, volume: 0.4)],
};

void main() {
  Directory('assets/sfx').createSync(recursive: true);
  for (final entry in sounds.entries) {
    final samples = render(entry.value);
    File('assets/sfx/${entry.key}.wav').writeAsBytesSync(encodeWav(samples));
    stdout.writeln('assets/sfx/${entry.key}.wav ${samples.length} samples');
  }
}

List<double> render(List<Tone> tones) {
  final out = <double>[];
  for (final tone in tones) {
    final count = (tone.seconds * sampleRate).round();
    var phase = 0.0;
    for (var i = 0; i < count; i++) {
      final progress = i / count;
      final freq = tone.frequency + ((tone.endFrequency ?? tone.frequency) - tone.frequency) * progress;
      phase += 2 * pi * freq / sampleRate;
      final wave = tone.square ? (sin(phase) >= 0 ? 0.6 : -0.6) : sin(phase);
      final attack = min(1.0, i / (sampleRate * 0.004));
      final release = pow(1 - progress, 2).toDouble();
      out.add(wave * tone.volume * attack * release);
    }
  }
  return out;
}

Uint8List encodeWav(List<double> samples) {
  final dataSize = samples.length * 2;
  final bytes = ByteData(44 + dataSize);
  void ascii(int offset, String text) {
    for (var i = 0; i < text.length; i++) {
      bytes.setUint8(offset + i, text.codeUnitAt(i));
    }
  }

  ascii(0, 'RIFF');
  bytes.setUint32(4, 36 + dataSize, Endian.little);
  ascii(8, 'WAVE');
  ascii(12, 'fmt ');
  bytes.setUint32(16, 16, Endian.little);
  bytes.setUint16(20, 1, Endian.little);
  bytes.setUint16(22, 1, Endian.little);
  bytes.setUint32(24, sampleRate, Endian.little);
  bytes.setUint32(28, sampleRate * 2, Endian.little);
  bytes.setUint16(32, 2, Endian.little);
  bytes.setUint16(34, 16, Endian.little);
  ascii(36, 'data');
  bytes.setUint32(40, dataSize, Endian.little);
  for (var i = 0; i < samples.length; i++) {
    bytes.setInt16(44 + i * 2, (samples[i].clamp(-1.0, 1.0) * 32767).round(), Endian.little);
  }
  return bytes.buffer.asUint8List();
}
