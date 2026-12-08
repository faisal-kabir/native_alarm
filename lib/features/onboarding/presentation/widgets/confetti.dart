import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/app_color.dart';

import 'dart:math' as math;

import 'package:flutter/widgets.dart';

const _confettiCount = 72;
const _confettiColors = [
  AppColor.primary,
  AppColor.white,
  AppColor.primaryLight,
  AppColor.lilacLight,
  AppColor.horizonMid,
];
const _confettiFoot = 84.0;
const _confettiCurve = Cubic(0.2, 0.7, 0.3, 1);
const _confettiBurst = 0.35;
const _confettiFall = 620.0;

/// One bit of [Confetti]: where it flies, how it turns, when.
final class ConfettiBit {
  const ConfettiBit({
    required this.dx,
    required this.dy,
    required this.turn,
    required this.duration,
    required this.delay,
    required this.size,
    required this.color,
    required this.round,
  });

  /// Act3.jsx Writing's `spec`: [count] bits thrown up and out in a fan,
  /// every third one long, every fourth round.
  static List<ConfettiBit> burst(math.Random random, {int? count}) =>
      List.generate(count ?? _confettiCount, (i) {
        final a = math.pi * (1.05 + random.nextDouble() * 0.9);
        final d = 140 + random.nextDouble() * 230;
        final s = 5 + random.nextDouble() * 6;
        return ConfettiBit(
          dx: math.cos(a) * d,
          dy: math.sin(a) * d - 60,
          turn: random.nextDouble() * 900 - 450,
          duration: 1300 + random.nextDouble() * 700,
          delay: random.nextDouble() * 120,
          size: Size(s, s * (i % 3 == 0 ? 2.2 : 1)),
          color: _confettiColors[i % _confettiColors.length],
          round: i % 4 == 0,
        );
      });

  final double dx;
  final double dy;

  /// Degrees by the end.
  final double turn;

  /// Milliseconds.
  final double duration;
  final double delay;
  final Size size;
  final Color color;

  /// An ellipse (`border-radius: 50%`), else 2 pt corners.
  final bool round;

  double get end => delay + duration;
}

/// Act3.jsx Writing's `.x-confetti`: [bits] burst from the foot's middle
/// ([_confettiFoot] above the bottom) when it is built, rise, then
/// fall away and fade. Played once; never takes a tap.
class Confetti extends StatefulWidget {
  const Confetti({required this.bits, super.key});

  final List<ConfettiBit> bits;

  @override
  State<Confetti> createState() => _ConfettiState();
}

class _ConfettiState extends State<Confetti>
    with SingleTickerProviderStateMixin {
  late final AnimationController _time = AnimationController(
    vsync: this,
    duration: Duration(
      milliseconds: widget.bits
          .fold<double>(0, (n, b) => math.max(n, b.end))
          .ceil(),
    ),
  )..forward().ignore();

  @override
  void dispose() {
    _time.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ExcludeSemantics(
      child: ClipRect(
        child: CustomPaint(
          size: Size.infinite,
          painter: _ConfettiPainter(widget.bits, _time),
        ),
      ),
    ),
  );
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.bits, this.time) : super(repaint: time);

  final List<ConfettiBit> bits;
  final AnimationController time;

  static double _lerp(double a, double b, double t) => a + (b - a) * t;

  @override
  void paint(Canvas canvas, Size size) {
    final ms = time.value * (time.duration?.inMilliseconds ?? 0);
    final origin = Offset(size.width / 2, size.height - _confettiFoot);
    final paint = Paint();
    for (final b in bits) {
      final raw = (ms - b.delay) / b.duration;
      if (raw <= 0) continue;
      final t = _confettiCurve.transform(raw.clamp(0, 1));
      // Three keyframes: half-size at the centre, the burst at 35 %, then
      // the fall, fading out.
      double x;
      double y;
      double scale;
      double turn;
      double opacity;
      const k = _confettiBurst;
      final w = b.size.width;
      final h = b.size.height;
      if (t < k) {
        final u = t / k;
        x = _lerp(-w / 2, b.dx, u);
        y = _lerp(-h / 2, b.dy, u);
        scale = _lerp(0.3, 1, u);
        turn = _lerp(0, b.turn / 2, u);
        opacity = 1;
      } else {
        final u = (t - k) / (1 - k);
        x = _lerp(b.dx, b.dx * 1.2, u);
        y = _lerp(b.dy, b.dy + _confettiFall, u);
        scale = 1;
        turn = _lerp(b.turn / 2, b.turn, u);
        opacity = 1 - u;
      }
      if (opacity <= 0) continue;
      paint.color = b.color.withValues(alpha: b.color.a * opacity);
      canvas
        ..save()
        // The bit's box starts at the origin (its top-left), then moves;
        // it turns and scales about its own centre.
        ..translate(origin.dx + x + w / 2, origin.dy + y + h / 2)
        ..rotate(turn * math.pi / 180)
        ..scale(scale);
      final rect = Rect.fromCenter(center: Offset.zero, width: w, height: h);
      if (b.round) {
        canvas.drawOval(rect, paint);
      } else {
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, Radius.circular(2.r)),
          paint,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.bits != bits;
}
