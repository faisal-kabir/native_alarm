import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/main.dart';
import 'package:flutter/services.dart';
import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/core/theme/app_color.dart';

import 'dart:async';

import 'package:eala/core/utils/keyframes.dart';
import 'package:eala/features/onboarding/presentation/widgets/ring/system_ring.dart';
import 'package:eala/features/onboarding/presentation/widgets/ring/ring_motion.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/widgets.dart';

const _beckonTime = Duration(milliseconds: 1600);
const _beckonRest = Duration(milliseconds: 800);
const _beckonAt = Duration(milliseconds: 1200);
const _beckonSwell = 1.025;
const _beckonRingScale = <double>[1, 1.04, 1.12];
const _beckonRingOpacity = <double>[0, .55, 0];
const _ringPressScale = 0.97;

/// The one button Eala names: full width, tall, in the ring's tint.
class RingButton extends StatefulWidget {
  const RingButton({
    required this.label,
    required this.locked,
    required this.disabled,
    required this.beckon,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool locked;
  final bool disabled;
  final bool beckon;
  final VoidCallback onTap;

  @override
  State<RingButton> createState() => _RingButtonState();
}

class _RingButtonState extends State<RingButton> with TickerProviderStateMixin {
  late final AnimationController _press = AnimationController.unbounded(
    vsync: this,
    value: 1,
  );
  late final AnimationController _beckon = AnimationController(
    vsync: this,
    duration: _beckonTime + _beckonRest,
  );
  Timer? _beckonStart;

  bool get _beckoning =>
      widget.beckon &&
      !widget.locked &&
      !MediaQuery.disableAnimationsOf(context);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncBeckon();
  }

  @override
  void didUpdateWidget(RingButton old) {
    super.didUpdateWidget(old);
    _syncBeckon();
  }

  void _syncBeckon() {
    if (_beckoning) {
      if (_beckon.isAnimating || _beckonStart != null) return;
      _beckonStart = Timer(_beckonAt, () {
        if (mounted) _beckon.repeat().ignore();
      });
    } else {
      _beckonStart?.cancel();
      _beckonStart = null;
      _beckon
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _beckonStart?.cancel();
    _press.dispose();
    _beckon.dispose();
    super.dispose();
  }

  bool get _pressable => !widget.locked && !widget.disabled;

  void _pressTo(double scale) {
    if (MediaQuery.disableAnimationsOf(context)) return;
    _press
        .animateWith(
          SpringSimulation(
            AppMotion.framerDefaultScale,
            _press.value,
            scale,
            _press.velocity,
          ),
        )
        .ignore();
  }

  void _tap() {
    HapticFeedback.lightImpact().ignore();
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final share =
        _beckonTime.inMicroseconds / (_beckonTime + _beckonRest).inMicroseconds;
    final button = Container(
      height: SystemRing.control,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColor.primary,
        borderRadius: BorderRadius.circular(SystemRing.control / 2),
      ),
      child: RingSwap(
        text: widget.label,
        style: appTheme(context).textTheme.bodyMedium!
            .copyWith(
              fontSize: 30.spMin,
              fontWeight: Dimension.textSemiBold,
              letterSpacing: -0.3,
              color: AppColor.white,
            )
            .system,
      ),
    );
    final drawn = AnimatedBuilder(
      animation: Listenable.merge([_press, _beckon]),
      builder: (context, child) {
        final f = (_beckon.value / share).clamp(0.0, 1.0);
        final on = _beckon.isAnimating;
        final swell = on
            ? keyframes(
                [1, _beckonSwell, 1],
                f,
                curve: AppMotion.framerEaseInOut,
              )
            : 1.0;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            if (on)
              Positioned.fill(
                child: Transform.scale(
                  scale: keyframes(
                    _beckonRingScale,
                    f,
                    curve: AppMotion.framerEaseOut,
                  ),
                  child: Opacity(
                    opacity: keyframes(
                      _beckonRingOpacity,
                      f,
                      curve: AppMotion.framerEaseOut,
                    ),
                    child: const CustomPaint(painter: _BeckonRing()),
                  ),
                ),
              ),
            Transform.scale(scale: _press.value * swell, child: child),
          ],
        );
      },
      child: button,
    );
    if (widget.locked) return ExcludeSemantics(child: drawn);
    return Semantics(
      button: true,
      enabled: !widget.disabled,
      label: widget.label,
      onTap: _pressable ? _tap : null,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: _pressable ? (_) => _pressTo(_ringPressScale) : null,
        onTapUp: _pressable ? (_) => _pressTo(1) : null,
        onTapCancel: _pressable ? () => _pressTo(1) : null,
        onTap: _pressable ? _tap : null,
        child: drawn,
      ),
    );
  }
}

/// `box-shadow: 0 0 0 2px`: a 2 pt line just outside the button.
class _BeckonRing extends CustomPainter {
  const _BeckonRing();

  @override
  void paint(Canvas canvas, Size size) {
    final r = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(size.height / 2),
    ).inflate(1);
    canvas.drawRRect(
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = AppColor.beckon,
    );
  }

  @override
  bool shouldRepaint(_BeckonRing old) => false;
}
