import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../../core/audio/sample_player.dart';

/// A first message playing on a clock (it has no recording yet), with the
/// soundtrack ([bed], a URL or a file on the device) under it while it plays.
/// Notifies on every change of [position] (seconds in) and [playing].
class MessagePlayer extends ChangeNotifier {
  MessagePlayer({required this.duration, required this._player, this.bed});

  static const Duration _tick = Duration(milliseconds: 50);

  final double duration;
  final String? bed;
  final SamplePlayer _player;
  Timer? _clock;
  double _position = 0;

  double get position => _position;

  bool get playing => _clock != null;

  void play() {
    if (playing) return;
    if (_position >= duration) _position = 0;
    final from = _position;
    final started = DateTime.now();
    _clock = Timer.periodic(_tick, (_) {
      _position =
          from + DateTime.now().difference(started).inMilliseconds / 1000;
      if (_position >= duration) {
        _position = duration;
        pause();
      } else {
        notifyListeners();
      }
    });
    final bed = this.bed;
    if (bed != null) {
      (bed.startsWith('http') ? _player.play(bed) : _player.playFile(bed))
          .catchError((Object _) {});
    }
    notifyListeners();
  }

  void pause() {
    if (!playing) return;
    _clock?.cancel();
    _clock = null;
    _player.stop();
    notifyListeners();
  }

  void seek(double seconds) {
    _position = seconds.clamp(0, duration);
    notifyListeners();
  }

  @override
  void dispose() {
    _clock?.cancel();
    _player.stop();
    super.dispose();
  }
}
