import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_color.dart';
import '../../../../core/theme/dimension.dart';
import '../../../../main.dart';

/// The seven days as circles of (width - 30) / 7, at most 46, spread to the edges:
/// a chosen day white, a free one on the card grey, and a day another time already
/// rings on (in [taken]) dashed. Used by the alarm editor and the onboarding.
class WeekdayPicker extends StatelessWidget {
  const WeekdayPicker({
    super.key,
    required this.days,
    this.taken = const [],
    required this.dayShort,
    required this.dayNames,
    this.awayLabel,
    required this.onToggle,
  });

  final List<int> days;

  /// Days another card rings (drawn dashed).
  final List<int> taken;
  final List<String> dayShort;
  final List<String> dayNames;
  final String Function(int day)? awayLabel;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final size = ((c.maxWidth - 30) / 7).clamp(0.0, 46.r);
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var d = 0; d < 7; d++)
              _Day(
                size: size,
                label: dayShort[d],
                on: days.contains(d),
                away: !days.contains(d) && taken.contains(d),
                semanticsLabel: !days.contains(d) && taken.contains(d)
                    ? awayLabel?.call(d) ?? dayNames[d]
                    : dayNames[d],
                onTap: () => onToggle(d),
              ),
          ],
        );
      },
    );
  }
}

class _Day extends StatefulWidget {
  const _Day({
    required this.size,
    required this.label,
    required this.on,
    required this.away,
    required this.semanticsLabel,
    required this.onTap,
  });

  final double size;
  final String label;
  final bool on;
  final bool away;
  final String semanticsLabel;
  final VoidCallback onTap;

  @override
  State<_Day> createState() => _DayState();
}

class _DayState extends State<_Day> {
  bool _down = false;

  void _press(bool down) => setState(() => _down = down);

  @override
  Widget build(BuildContext context) {
    final on = widget.on;
    final away = widget.away;
    return Semantics(
      button: true,
      toggled: on,
      label: widget.semanticsLabel,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _press(true),
        onTapUp: (_) => _press(false),
        onTapCancel: () => _press(false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _down ? 0.92 : 1,
          duration: const Duration(milliseconds: 250),
          curve: const Cubic(0.3, 1.4, 0.5, 1),
          child: CustomPaint(
            foregroundPainter: away ? const _DashedRing() : null,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: widget.size,
              height: widget.size,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: on
                    ? AppColor.white
                    : away
                    ? AppColor.transparent
                    : AppColor.cardColor,
              ),
              child: Text(
                widget.label,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.visible,
                style: appTheme(context).textTheme.labelLarge!.copyWith(
                  fontSize: 13.spMin,
                  fontWeight: Dimension.textSemiBold,
                  letterSpacing: -0.2,
                  color: on
                      ? AppColor.onPrimary
                      : away
                      ? AppColor.textGrey
                      : AppColor.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A 1.5 dashed circle inside the day's box (a day another card rings).
class _DashedRing extends CustomPainter {
  const _DashedRing();

  @override
  void paint(Canvas canvas, Size size) {
    const w = 1.5;
    final path = Path()
      ..addOval(
        Rect.fromCircle(
          center: size.center(Offset.zero),
          radius: (size.shortestSide - w) / 2,
        ),
      );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..color = AppColor.dayAwayEdge;
    for (final m in path.computeMetrics()) {
      // Dashes two widths long, as many as fit evenly at about three widths apart.
      final n = (m.length / (3 * w)).round();
      for (var i = 0; i < n; i++) {
        final d = i * m.length / n;
        canvas.drawPath(m.extractPath(d, d + 2 * w), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedRing old) => false;
}
