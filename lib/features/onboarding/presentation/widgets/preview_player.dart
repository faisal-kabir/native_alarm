import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../../core/audio/sample_player.dart';

/// Something short to hear before choosing it: a voice sample, a soundtrack
/// preview or an alarm sound. [length] is how long it plays (already capped).
@immutable
final class PreviewClip {
  const PreviewClip({required this.id, required this.length, this.asset});

  /// Unique across every row that can play (`voice:astra`, `ring:chime`).
  final String id;

  /// The bundled sound; null plays nothing out loud.
  final String? asset;
  final Duration length;
}

/// One preview at a time on the app's [SamplePlayer], wherever it was started:
/// from its URL (or a file on the device), cut at the clip's length. [owner] is the
/// clip playing; [progress] runs 0…1 for it and is 0 for every other clip. It owns
/// the [SamplePlayer] it is given and disposes it with itself.
class PreviewPlayer extends ChangeNotifier {
  PreviewPlayer(this._player) {
    _done = _player.onComplete.listen((_) => stop());
  }

  static const Duration _tick = Duration(milliseconds: 50);

  final SamplePlayer _player;
  late final StreamSubscription<void> _done;
  final ValueNotifier<double> _progress = ValueNotifier(0);
  Timer? _clock;
  String? _owner;

  String? get owner => _owner;

  bool isPlaying(String id) => _owner == id;

  ValueListenable<double> get progress => _progress;

  void toggle(PreviewClip clip) {
    if (_owner == clip.id) {
      stop();
      return;
    }
    final source = clip.asset;
    if (source == null) return;
    _clock?.cancel();
    _owner = clip.id;
    _progress.value = 0;
    notifyListeners();
    final started = DateTime.now();
    _clock = Timer.periodic(_tick, (_) {
      final t =
          DateTime.now().difference(started).inMilliseconds /
          clip.length.inMilliseconds;
      if (t >= 1) {
        stop();
      } else {
        _progress.value = t;
      }
    });
    (source.startsWith('http')
            ? _player.play(source)
            : _player.playFile(source))
        .catchError((Object _) {
          if (_owner == clip.id) stop();
        });
  }

  void stop() {
    _clock?.cancel();
    _clock = null;
    if (_owner == null) return;
    _owner = null;
    _progress.value = 0;
    _player.stop();
    notifyListeners();
  }

  void release(String id) {
    if (_owner == id) stop();
  }

  @override
  void dispose() {
    _clock?.cancel();
    _done.cancel();
    _player.dispose();
    _progress.dispose();
    super.dispose();
  }
}
