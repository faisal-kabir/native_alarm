import 'dart:math' as math;

/// `waveformFor` (src/lib/audioState.js): a voice message's bar heights,
/// 0.18–1, the same for the same id on every device.
///
/// The prototype's generator runs in JavaScript doubles, where
/// `seed * 1103515245` overflows 2^53 and rounds; this runs in the same
/// doubles so the bars come out identical.
List<double> waveformFor(String? id, {int bars = 48}) {
  var seed = 0;
  final s = (id == null || id.isEmpty) ? 'eala' : id;
  for (final c in s.codeUnits) {
    seed = (seed * 31 + c) % 100000;
  }
  var x = seed.toDouble();
  return [
    for (var i = 0; i < bars; i++)
      () {
        x = (x * 1103515245 + 12345) % 2147483648;
        final r = x / 2147483648;
        // Quieter at the very start and end, like a spoken line.
        final envelope = math.sin(i / (bars - 1) * math.pi) * 0.55 + 0.45;
        return 0.18 + r * 0.82 * envelope;
      }(),
  ];
}
