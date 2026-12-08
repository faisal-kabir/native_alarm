import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/core/theme/app_color.dart';

import 'dart:async';
import 'dart:math' as math;

import 'package:eala/core/utils/keyframes.dart';
import 'package:eala/features/onboarding/presentation/widgets/alarm_clock_icon.dart';
import 'package:flutter/widgets.dart';

const _ringShakeTurns = <double>[0, -16, 14, -12, 10, -6, 0, 0];
const _ringShakeTimes = <double>[0, .07, .14, .21, .28, .35, .42, 1];
const _ringShake = Duration(milliseconds: 1300);

/// The alarm glyph, ringing: a quick shake, a pause, again, for as long as
/// it rings. Still under reduced motion.
class RingingGlyph extends StatefulWidget {
  const RingingGlyph({
    required this.size,
    this.color = AppColor.systemGray,
    this.turns = _ringShakeTurns,
    this.times = _ringShakeTimes,
    this.round = _ringShake,
    this.rest = Duration.zero,
    this.origin = const Alignment(0, -0.2),
    super.key,
  });

  final double size;
  final Color color;

  /// Degrees at [times] through one [round], then [rest] still.
  final List<double> turns;
  final List<double>? times;
  final Duration round;
  final Duration rest;

  /// The pivot (`transform-origin`).
  final Alignment origin;

  @override
  State<RingingGlyph> createState() => _RingingGlyphState();
}

class _RingingGlyphState extends State<RingingGlyph>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.round + widget.rest,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _c
        ..stop()
        ..value = 0;
    } else if (!_c.isAnimating) {
      _c.repeat().ignore();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.round + widget.rest;
    final share = widget.round.inMicroseconds / total.inMicroseconds;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) {
        final t = (_c.value / share).clamp(0.0, 1.0);
        final deg = keyframes(
          widget.turns,
          t,
          times: widget.times,
          curve: AppMotion.framerEaseInOut,
        );
        return Transform.rotate(
          angle: deg * math.pi / 180,
          alignment: widget.origin,
          child: child,
        );
      },
      child: AlarmClockIcon(size: widget.size, color: widget.color),
    );
  }
}
