import 'dart:math' as math;

/// One stretch of speech in a recording: from `start` to `end` seconds, the
/// voice says the words up to and including `lastWord`, then pauses.
typedef SpeechMark = ({double start, double end, String lastWord});

/// `reminders.js` `RECORDED`: a message as recorded, with where its voice
/// speaks and pauses (found by listening for the pauses).
final class RecordedMessage {
  const RecordedMessage({
    required this.duration,
    required this.text,
    required this.marks,
  });

  /// Seconds.
  final double duration;
  final String text;
  final List<SpeechMark> marks;

  /// The words as the screen sets them, punctuation attached.
  /// The user's own words as a message: each sentence read at [wordsPerSecond]
  /// with a [pause] after it (no recording yet; Eala writes the real one).
  factory RecordedMessage.spoken(String text) {
    final sentences = [
      for (final m in RegExp(r'[^.!?]+[.!?]*').allMatches(text))
        if (m[0]!.trim().isNotEmpty) m[0]!.trim(),
    ];
    final marks = <SpeechMark>[];
    var at = 0.0;
    for (final s in sentences) {
      final words = s.split(RegExp(r'\s+'));
      final end = at + words.length / wordsPerSecond;
      marks.add((start: at, end: end, lastWord: words.last));
      at = end + pause;
    }
    return RecordedMessage(
      duration: marks.isEmpty ? 1 : marks.last.end + pause,
      text: sentences.join(' '),
      marks: marks,
    );
  }

  static const double wordsPerSecond = 2.4;
  static const double pause = 0.8;

  List<String> get words =>
      text.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
}

final _notLetter = RegExp(r'[^\p{L}]', unicode: true);

/// Letters carry the time a word takes to say better than a head count,
/// and a comma or full stop is a breath.
int _weight(String w) => w.replaceAll(_notLetter, '').length + 2;

/// The index after the first [word] at or past [from]; [words].length when
/// there is none.
int _through(List<String> words, int from, String word) {
  for (var i = from; i < words.length; i++) {
    if (words[i] == word) return i + 1;
  }
  return words.length;
}

/// `wordsSpokenAt`: how many of [words] have been spoken [position] seconds
/// in. Without [marks], the fraction of the way through; with them, the
/// words advance only while the voice speaks and hold through each pause.
int wordsSpokenAt(
  List<String> words,
  double position,
  double duration, [
  List<SpeechMark>? marks,
]) {
  if (marks == null) {
    return (words.length * math.min(1, position / duration)).round();
  }
  var from = 0;
  for (final m in marks) {
    final to = _through(words, from, m.lastWord);
    if (position < m.start) return from;
    if (position <= m.end) {
      final span = words.sublist(from, to);
      final total = span.fold(0, (n, w) => n + _weight(w));
      final target =
          (position - m.start) / math.max(0.01, m.end - m.start) * total;
      var run = 0;
      for (var i = 0; i < span.length; i++) {
        run += _weight(span[i]);
        if (run > target) return from + i + 1;
      }
      return to;
    }
    from = to;
  }
  return words.length;
}

/// Act3.jsx Hear's teaser: the message plays from the start to the end of
/// the sentence being spoken `from` seconds in, then stops; the words after
/// it wait for the alarm.
final class MessageTease {
  factory MessageTease.of(RecordedMessage message, {double from = 10}) {
    final words = message.words;
    final first = message.marks.indexWhere((m) => m.end >= from);
    final mark = first < 0 ? message.marks.length - 1 : first;
    var count = 0;
    for (var i = 0; i <= mark; i++) {
      count = _through(words, count, message.marks[i].lastWord);
    }
    return MessageTease._(
      at: message.marks[mark].end + _overhang,
      words: count,
    );
  }

  const MessageTease._({required this.at, required this.words});

  /// A breath after the sentence's last word.
  static const _overhang = 0.35;

  /// Where the preview stops, in seconds.
  final double at;

  /// How many words it speaks.
  final int words;
}
