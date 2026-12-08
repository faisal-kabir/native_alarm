import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:flutter/services.dart';
import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/main.dart';

import 'dart:async';
import 'dart:math' as math;

import 'package:eala/core/theme/css_shadow.dart';
import 'package:eala/core/utils/keyframes.dart';
import 'package:eala/features/onboarding/presentation/widgets/ring/system_ring.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/widgets.dart';

const _slidePeek = Duration(milliseconds: 1100);
const _slideShimmer = Duration(milliseconds: 2400);
const _slideShimmerRest = Duration(milliseconds: 400);
const _slidePeekFirst = Duration(milliseconds: 900);
const _slidePeekEvery = Duration(milliseconds: 2600);
const _slidePeekX = <double>[0, 34, 0, 14, 0];
const _slidePeekTimes = <double>[0, .35, .65, .82, 1];
const _slideDone = 0.8;
const _slideHome = Duration(milliseconds: 120);
const _slideBack = SpringDescription(mass: 1, stiffness: 500, damping: 34);
const _slideLabelGone = 0.45;

/// iOS's own slide to stop (iOS 26): a tall dark track, a near-full-height
/// glass knob holding a white rounded square, and the words beside it with
/// the system's shimmer running through them. Past 80 % it stops the ring;
/// short of that the knob springs home.
class SlideToStop extends StatefulWidget {
  const SlideToStop({
    required this.onStop,
    this.disabled = false,
    this.locked = false,
    this.nudge = false,
    super.key,
  });

  final VoidCallback onStop;

  /// Shown but not slidable (Face ID is running).
  final bool disabled;

  /// Shown only, and hidden from screen readers (onboarding's demo).
  final bool locked;

  /// Until touched, the knob peeks along the track every couple of seconds.
  final bool nudge;

  static const double pad = 4;
  static const double knob = SystemRing.control - pad * 2;

  @override
  State<SlideToStop> createState() => _SlideToStopState();
}

class _SlideToStopState extends State<SlideToStop>
    with TickerProviderStateMixin {
  late final AnimationController _x = AnimationController.unbounded(
    vsync: this,
  );
  late final AnimationController _peek = AnimationController(
    vsync: this,
    duration: _slidePeek,
  )..addListener(_peekTick);
  late final AnimationController _shine = AnimationController(
    vsync: this,
    duration: _slideShimmer + _slideShimmerRest,
  );
  Timer? _peekFirst;
  Timer? _peekEvery;
  double _range = 1;
  bool _touched = false;
  bool _dragging = false;
  bool _done = false;

  bool get _reduced => MediaQuery.disableAnimationsOf(context);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_reduced) {
      _shine
        ..stop()
        ..value = 1;
    } else if (!_shine.isAnimating) {
      _shine.repeat().ignore();
    }
    _syncNudge();
  }

  @override
  void didUpdateWidget(SlideToStop old) {
    super.didUpdateWidget(old);
    _syncNudge();
  }

  void _syncNudge() {
    final on = widget.nudge && !widget.locked && !_reduced && !_touched;
    if (on && _peekFirst == null) {
      _peekFirst = Timer(_slidePeekFirst, _doPeek);
      _peekEvery = Timer.periodic(_slidePeekEvery, (_) => _doPeek());
    } else if (!on) {
      _stopNudge();
    }
  }

  void _stopNudge() {
    _peekFirst?.cancel();
    _peekEvery?.cancel();
    _peekFirst = null;
    _peekEvery = null;
  }

  void _doPeek() {
    if (!mounted || _touched || _dragging) return;
    _peek.forward(from: 0).ignore();
  }

  void _peekTick() {
    if (_touched) return;
    _x.value = keyframes(
      _slidePeekX,
      _peek.value,
      times: _slidePeekTimes,
      curve: AppMotion.framerEaseInOut,
    );
  }

  @override
  void dispose() {
    _stopNudge();
    _x.dispose();
    _peek.dispose();
    _shine.dispose();
    super.dispose();
  }

  bool get _slidable => !widget.disabled && !widget.locked;

  void _touch() {
    _touched = true;
    _peek.stop();
    _stopNudge();
  }

  void _finish() {
    if (_done || !_slidable) return;
    _done = true;
    HapticFeedback.mediumImpact().ignore();
    widget.onStop();
  }

  void _dragStart(DragStartDetails _) {
    _touch();
    _dragging = true;
    _x.stop();
  }

  void _dragUpdate(DragUpdateDetails d) {
    _x.value = (_x.value + d.delta.dx).clamp(0, _range);
  }

  void _dragEnd(DragEndDetails _) {
    _dragging = false;
    if (_x.value >= _range * _slideDone) {
      _x
          .animateTo(
            _range,
            duration: _slideHome,
            curve: AppMotion.framerEaseOut,
          )
          .ignore();
      _finish();
    } else {
      _x.animateWith(SpringSimulation(_slideBack, _x.value, 0, 0)).ignore();
    }
  }

  @override
  Widget build(BuildContext context) {
    const knob = SlideToStop.knob;
    const pad = SlideToStop.pad;
    final label = appTheme(context).textTheme.bodyMedium!
        .copyWith(
          fontSize: 28.spMin,
          fontWeight: Dimension.textRegular,
          letterSpacing: -0.2,
          color: AppColor.white,
        )
        .system;
    final shineShare =
        _slideShimmer.inMicroseconds /
        (_slideShimmer + _slideShimmerRest).inMicroseconds;
    final track = LayoutBuilder(
      builder: (context, constraints) {
        _range = math.max(1, constraints.maxWidth - knob - pad * 2);
        return Listener(
          onPointerDown: (_) => _touch(),
          child: Container(
            height: SystemRing.control,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColor.cardColor,
              borderRadius: BorderRadius.circular(SystemRing.control / 2),
            ),
            child: AnimatedBuilder(
              animation: Listenable.merge([_x, _shine]),
              builder: (context, _) {
                final gone = _range * _slideLabelGone;
                final shown = (1 - _x.value / gone).clamp(0.0, 1.0);
                final t = (_shine.value / shineShare).clamp(0.0, 1.0);
                return Stack(
                  children: [
                    Positioned(
                      left: knob + pad + 22,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: Opacity(
                          opacity: shown,
                          child: ShaderMask(
                            blendMode: BlendMode.srcIn,
                            shaderCallback: (bounds) => _shimmer(bounds, t),
                            child: Text(
                              appLanguage(context).onboarding_snooze_slide,
                              style: label,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: pad + _x.value,
                      top: pad,
                      child: GestureDetector(
                        onHorizontalDragStart: _slidable ? _dragStart : null,
                        onHorizontalDragUpdate: _slidable ? _dragUpdate : null,
                        onHorizontalDragEnd: _slidable ? _dragEnd : null,
                        child: const _Knob(),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
    if (widget.locked) return ExcludeSemantics(child: track);
    return Semantics(
      button: true,
      enabled: !widget.disabled,
      label: appLanguage(context).onboarding_slide_to_stop,
      onTap: _slidable ? _finish : null,
      excludeSemantics: true,
      child: track,
    );
  }

  /// The bright band, at [t] (0–1) of its run from left to right: a
  /// gradient 2.5 times the words' width whose position runs 100 % → 0 %.
  static Shader _shimmer(Rect bounds, double t) {
    final w = bounds.width;
    final left = -1.5 * w * (1 - t);
    return const LinearGradient(
      colors: [
        AppColor.systemGray,
        AppColor.systemGray,
        AppColor.slideShine,
        AppColor.systemGray,
        AppColor.systemGray,
      ],
      stops: [0, 0.35, 0.5, 0.65, 1],
    ).createShader(Rect.fromLTWH(left, 0, w * 2.5, bounds.height));
  }
}

/// The liquid-glass knob: dark, a lighter rim, a warm catch of light on its
/// upper edge, and a white rounded square.
class _Knob extends StatelessWidget {
  const _Knob();

  @override
  Widget build(BuildContext context) {
    const size = SlideToStop.knob;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        // circle at 50% 28%, reaching the farthest corner.
        gradient: const RadialGradient(
          center: Alignment(0, -0.44),
          radius: 0.8766,
          colors: [AppColor.slotFree, AppColor.knobMid, AppColor.knobDark],
          stops: [0, 0.55, 1],
        ),
        boxShadow: [cssShadow(AppColor.knobShadow, y: 6, blur: 18)],
      ),
      foregroundDecoration: const _KnobInsets(),
      child: Container(
        width: 38.w,
        height: 38.h,
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(9.r),
        ),
      ),
    );
  }
}

/// The knob's inset light: its warm top catch and its 1 pt rim.
class _KnobInsets extends Decoration {
  const _KnobInsets();

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) =>
      _KnobInsetsPainter();
}

class _KnobInsetsPainter extends BoxPainter {
  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final size = configuration.size!;
    paintInsetShadows(
      canvas,
      RRect.fromRectAndRadius(offset & size, Radius.circular(size.width / 2)),
      const [
        CssInsetShadow(AppColor.knobCatch, y: 1.5),
        CssInsetShadow(AppColor.progressTrack, spread: 1),
      ],
    );
  }
}
