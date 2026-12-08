import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/core/theme/app_color.dart';

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

const _bloomWarm = (AppColor.horizonMid, AppColor.horizonDark);
const _bloomCool = (AppColor.bloomBlue, AppColor.bloomLilac);
const _bloomDusk = (AppColor.bloomRose, AppColor.horizonMid);
const _bloomTop = -90.0;
const _bloomSize = 520.0;
const _breatheTime = Duration(seconds: 12);
const _breatheTurn = 5.0;
const _breatheScale = 1.07;
const _petalAngles = [-80.0, -48.0, -16.0, 16.0, 48.0, 80.0];
const _petalWidth = 150.0;
const _petalHeight = 250.0;
const _petalOpacity = 0.42;
const _petalBlur = 40.0;
const _bloomMaskStops = [0.45, 0.92];

/// The bloom's colours: which pair of petal colours it alternates.
enum BloomTone {
  warm(_bloomWarm),
  cool(_bloomCool),
  dusk(_bloomDusk);

  BloomTone(this.colors);

  final (Color, Color) colors;
}

/// fresh.css `.x-bloom` (kit.jsx `Bloom`): the blurred glass flower behind
/// most onboarding screens. Six soft petals (blurred 40, at 42 %) with six
/// glass outlines over them, fading out towards its foot, breathing (7 %
/// larger and 5° round, every 12 s; still under reduced motion).
///
/// Laid out in a screen's [Stack], it places itself: a [size] square,
/// centred, [top] from the screen's top. Draws nothing a finger or a screen
/// reader can find.
class Bloom extends StatefulWidget {
  const Bloom({
    this.tone = BloomTone.warm,
    this.top = _bloomTop,
    this.size = _bloomSize,
    super.key,
  });

  final BloomTone tone;
  final double top;
  final double size;

  @override
  State<Bloom> createState() => _BloomState();
}

class _BloomState extends State<Bloom> with SingleTickerProviderStateMixin {
  late final AnimationController _breathe = AnimationController(
    vsync: this,
    duration: _breatheTime,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _breathe
        ..stop()
        ..value = 0;
    } else if (!_breathe.isAnimating) {
      _breathe.repeat().ignore();
    }
  }

  @override
  void dispose() {
    _breathe.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    return Positioned(
      top: widget.top,
      left: 0,
      right: 0,
      height: size,
      child: IgnorePointer(
        child: ExcludeSemantics(
          child: OverflowBox(
            minWidth: size,
            maxWidth: size,
            child: AnimatedBuilder(
              animation: _breathe,
              builder: (context, child) {
                // `ease-in-out` from 0 to 50 % and back.
                final half = _breathe.value < 0.5
                    ? _breathe.value * 2
                    : (1 - _breathe.value) * 2;
                final t = AppMotion.framerEaseInOut.transform(half);
                return Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..rotateZ(t * _breatheTurn * math.pi / 180)
                    ..scaleByDouble(
                      1 + (_breatheScale - 1) * t,
                      1 + (_breatheScale - 1) * t,
                      1,
                      1,
                    ),
                  child: child,
                );
              },
              child: RepaintBoundary(
                child: CustomPaint(
                  size: Size.square(size),
                  painter: _BloomPainter(widget.tone.colors),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BloomPainter extends CustomPainter {
  const _BloomPainter(this.colors);

  final (Color, Color) colors;

  @override
  void paint(Canvas canvas, Size size) {
    final box = Offset.zero & size;
    final centre = size.center(Offset.zero);
    canvas
      ..save()
      ..clipRect(box)
      ..saveLayer(box, Paint());
    // The soft petals, then the glass ones over them.
    for (final (i, angle) in _petalAngles.indexed) {
      final colour = i.isEven ? colors.$1 : colors.$2;
      _petal(canvas, centre, angle, (pivot) {
        canvas.drawOval(
          Rect.fromLTWH(
            pivot.dx - _petalWidth / 2,
            pivot.dy - _petalHeight,
            _petalWidth,
            _petalHeight,
          ),
          Paint()
            ..color = colour.withValues(alpha: colour.a * _petalOpacity)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, _petalBlur),
        );
      }, pivot: centre);
    }
    for (final angle in _petalAngles) {
      // A content-box petal with a 1 pt border: 152 × 252 from the same
      // corner, so it pivots 1 right and 2 below the soft one's foot.
      final rect = Rect.fromLTWH(
        centre.dx - _petalWidth / 2,
        centre.dy - _petalHeight,
        _petalWidth + 2,
        _petalHeight + 2,
      );
      _petal(canvas, centre, angle, (_) {
        canvas
          ..drawOval(rect, Paint()..color = AppColor.glassFill)
          ..drawOval(
            rect.deflate(0.5),
            Paint()
              ..color = AppColor.glassEdge
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1,
          );
      }, pivot: rect.bottomCenter);
    }
    // The fade towards the foot (`mask-image`).
    canvas
      ..drawRect(
        box,
        Paint()
          ..blendMode = BlendMode.dstIn
          ..shader = ui.Gradient.linear(
            Offset.zero,
            Offset(0, size.height),
            const [AppColor.onPrimary, AppColor.transparent],
            _bloomMaskStops,
          ),
      )
      ..restore()
      ..restore();
  }

  static void _petal(
    Canvas canvas,
    Offset centre,
    double angle,
    void Function(Offset pivot) draw, {
    required Offset pivot,
  }) {
    canvas
      ..save()
      ..translate(pivot.dx, pivot.dy)
      ..rotate(angle * math.pi / 180)
      ..translate(-pivot.dx, -pivot.dy);
    draw(pivot);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_BloomPainter old) => old.colors != colors;
}
