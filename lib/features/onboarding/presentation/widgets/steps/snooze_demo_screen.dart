import 'package:eala/core/widgets/rise_in.dart';
import 'package:eala/core/widgets/ghost_button.dart';
import 'package:flutter/services.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/main.dart';

import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:eala/features/onboarding/presentation/widgets/ring/system_ring.dart';
import 'package:flutter/widgets.dart';

const _leaveTime = Duration(milliseconds: 500);
const _countTime = Duration(milliseconds: 900);
const _rollFast = Duration(milliseconds: 42);
const _rollSlow = Duration(milliseconds: 70);
const _rollSlower = Duration(milliseconds: 40);
const _rollSettle = Duration(milliseconds: 420);
const _stopBeat = Duration(milliseconds: 150);
const _leaveDoneReduced = Duration(milliseconds: 120);
const _leaveDone = Duration(milliseconds: 520);
const _countDelay = Duration(milliseconds: 260);
const _screenSide = 20.0;
const _screenTop = 54.0;
const _digitEnd = Duration(milliseconds: 450);
const _digit = Duration(milliseconds: 200);
const _digitEndCurve = Cubic(0.2, 1.25, 0.35, 1);
const _digitCurve = Cubic(0.2, 0.8, 0.2, 1);
const _digitBlur = 4.0;
const _digitDrop = 0.04;
const _digitScale = 0.98;
const _leaveCurve = Cubic(0.4, 0, 0.2, 1);
const _leaveBlur = 10.0;
const _leaveScale = 0.94;
const _hintOut = Duration(milliseconds: 350);
const _hintOutLift = 6.0;
const _hintIn = Duration(milliseconds: 600);
const _hintInDelay = Duration(milliseconds: 200);
const _hintInLift = 8.0;
const _segShades = [
  AppColor.primary,
  AppColor.primaryDeep,
  AppColor.primaryDeeper,
];
const _riseDuration = Duration(milliseconds: 600);
const _segFrom = 0.2;

/// Act1.jsx `SnoozeDemo` (03): the alarm they already have, on our iPhone
/// ring. Snooze three times (the minutes roll 30 → 39 → 48 → 57), then the
/// slider wakes; stopping shows what it cost.
class SnoozeDemoScreen extends StatefulWidget {
  const SnoozeDemoScreen({
    required this.onBack,
    required this.onNext,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onNext;

  /// Three snoozes; then only the slider is left.
  static const snoozes = 3;
  static const snoozeMinutes = 9;
  static const times = ['6:30', '6:39', '6:48', '6:57'];

  @override
  State<SnoozeDemoScreen> createState() => _SnoozeDemoScreenState();
}

class _SnoozeDemoScreenState extends State<SnoozeDemoScreen>
    with TickerProviderStateMixin {
  int _n = 0;
  int _min = 30;
  bool _last = false;
  bool _spinning = false;
  bool _leaving = false;
  bool _stopped = false;
  int _round = 0;
  int _shownLost = 0;

  /// Digits on screen before the first snooze never animate.
  Set<String> _firstDigits = {'0-3', '1-0'};
  final List<Timer> _timers = [];

  late final AnimationController _leave = AnimationController(
    vsync: this,
    duration: _leaveTime,
  );
  late final AnimationController _count = AnimationController(
    vsync: this,
    duration: _countTime,
  )..addListener(_counted);

  bool get _reduced => MediaQuery.disableAnimationsOf(context);
  bool get _locked => _n >= SnoozeDemoScreen.snoozes || _spinning;
  bool get _open => _n >= SnoozeDemoScreen.snoozes && !_spinning;

  @override
  void dispose() {
    _cancel();
    _leave.dispose();
    _count.dispose();
    super.dispose();
  }

  void _after(Duration d, VoidCallback f) {
    _timers.add(
      Timer(d, () {
        if (mounted) f();
      }),
    );
  }

  void _cancel() {
    for (final t in _timers) {
      t.cancel();
    }
    _timers.clear();
  }

  /// One minute at a time up to [target], slowing into the last.
  void _tick(int target) {
    if (_min >= target) {
      setState(() => _spinning = false);
      return;
    }
    final left = target - _min;
    setState(() {
      _min += 1;
      _last = left == 1;
    });
    if (left > 1) {
      _after(
        left > 3 ? _rollFast : _rollSlow + _rollSlower * (3 - left),
        () => _tick(target),
      );
    } else {
      _after(_rollSettle, () {
        setState(() => _spinning = false);
        if (_open) _wake();
      });
    }
  }

  /// The slider wakes: a double tap of haptics.
  void _wake() {
    HapticFeedback.lightImpact().ignore();
    _after(const Duration(milliseconds: 50), HapticFeedback.lightImpact);
  }

  void _snooze() {
    if (_n >= SnoozeDemoScreen.snoozes || _spinning) return;
    // The ring's button has already given its haptic.
    setState(() {
      // The 0 of 6:30 is about to roll; a later 0 (6:40, 6:50) animates.
      _firstDigits.remove('1-0');
      _n += 1;
      _spinning = true;
    });
    _tick(30 + _n * SnoozeDemoScreen.snoozeMinutes);
  }

  /// One movement: the knob lands, the alarm sinks back and fades (the nav
  /// stays), then the result builds up.
  void _stop() {
    _after(_stopBeat, () {
      setState(() => _leaving = true);
      if (!_reduced) _leave.forward(from: 0).ignore();
      _after(_reduced ? _leaveDoneReduced : _leaveDone, _showResult);
    });
  }

  void _showResult() {
    setState(() => _stopped = true);
    if (_reduced) {
      setState(() => _shownLost = _target);
      return;
    }
    _after(_countDelay, () => _count.forward(from: 0).ignore());
  }

  int get _target => _n * SnoozeDemoScreen.snoozeMinutes;

  void _counted() {
    final k = _count.value;
    setState(() => _shownLost = (_target * (1 - math.pow(1 - k, 3))).round());
    if (_count.isCompleted) HapticFeedback.lightImpact().ignore();
  }

  void _replay() {
    _cancel();
    _count.reset();
    _leave.reset();
    setState(() {
      _firstDigits = {'0-3', '1-0'};
      _n = 0;
      _min = 30;
      _last = false;
      _spinning = false;
      _leaving = false;
      _stopped = false;
      _shownLost = 0;
      _round += 1;
    });
  }

  @override
  Widget build(BuildContext context) => _stopped
      ? _Result(
          key: ValueKey('done$_round'),
          snoozes: _n,
          lost: _shownLost,
          onBack: widget.onBack,
          onNext: widget.onNext,
          onReplay: _replay,
        )
      : _ring(context);

  Widget _ring(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;
    final open = _open;
    final digits = '$_min'.split('');
    final clock = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('6:'),
        for (final (k, d) in digits.indexed)
          _Digit(
            key: ValueKey('$k-$d'),
            digit: d,
            animate: !_firstDigits.contains('$k-$d'),
            last: _last,
          ),
      ],
    );
    final hint = appTheme(context).textTheme.bodyMedium!
        .copyWith(
          fontSize: 16.spMin,
          fontWeight: Dimension.textSemiBold,
          color: AppColor.primary,
        )
        .inter;
    final strings = appLanguage(context);
    final hints = [
      strings.onboarding_snooze_hint_1,
      strings.onboarding_snooze_hint_2,
      strings.onboarding_snooze_hint_3,
    ];
    return KeyedSubtree(
      key: ValueKey('ring$_round'),
      child: Stack(
        fit: StackFit.expand,
        children: [
          _Leave(
            t: _leave,
            leaving: _leaving,
            child: SystemRing(
              title: strings.onboarding_snooze_alarm,
              button: strings.onboarding_snooze_button,
              clock: '6:30',
              clockChild: clock,
              beckon: !_locked,
              buttonLocked: _locked,
              slideLocked: !open,
              nudge: open,
              dimLocked: true,
              opened: open,
              onOpen: _snooze,
              onStop: _stop,
            ),
          ),
          Positioned(
            left: _screenSide.w,
            right: _screenSide.w,
            top: _screenTop.h,
            child: StepTopBar(
              progress: 0.14,
              onBack: widget.onBack,
              padding: EdgeInsets.zero,
            ),
          ),
          Positioned(
            left: _screenSide.w,
            right: _screenSide.w,
            top: 116.h,
            child: _Leave(
              t: _leave,
              leaving: _leaving,
              child: StepKicker(strings.onboarding_snooze_kicker, top: 0),
            ),
          ),
          Positioned(
            left: _screenSide.w,
            right: _screenSide.w,
            bottom: bottom + 320,
            child: IgnorePointer(
              child: _HintOut(
                gone: open,
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    hints[math.min(_n, 2)],
                    textAlign: TextAlign.center,
                    style: hint,
                  ),
                ),
              ),
            ),
          ),
          if (open)
            Positioned(
              left: _screenSide.w,
              right: _screenSide.w,
              bottom: bottom + 166,
              child: IgnorePointer(
                child: _Leave(
                  t: _leave,
                  leaving: _leaving,
                  child: _HintIn(
                    child: Semantics(
                      liveRegion: true,
                      child: Text(
                        strings.onboarding_snooze_slide_hint,
                        textAlign: TextAlign.center,
                        style: appTheme(context).textTheme.bodyMedium!
                            .copyWith(
                              fontSize: 15.spMin,
                              fontWeight: Dimension.textSemiBold,
                              height: 20 / 15,
                              color: AppColor.primary,
                            )
                            .inter,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// `fxDigit`: a changed digit fades up where it stands; the last minute
/// settles slower, with a bounce. The clock's style comes from above.
class _Digit extends StatefulWidget {
  const _Digit({
    required this.digit,
    required this.animate,
    required this.last,
    super.key,
  });

  final String digit;
  final bool animate;
  final bool last;

  @override
  State<_Digit> createState() => _DigitState();
}

class _DigitState extends State<_Digit> with SingleTickerProviderStateMixin {
  late final AnimationController _in = AnimationController(
    vsync: this,
    duration: widget.last ? _digitEnd : _digit,
    value: widget.animate ? 0 : 1,
  );
  late final Curve _curve = widget.last ? _digitEndCurve : _digitCurve;

  @override
  void initState() {
    super.initState();
    if (widget.animate) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (MediaQuery.disableAnimationsOf(context)) {
          _in.value = 1;
        } else {
          _in.forward().ignore();
        }
      });
    }
  }

  @override
  void dispose() {
    _in.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = DefaultTextStyle.of(context).style.fontSize ?? 0;
    return AnimatedBuilder(
      animation: _in,
      builder: (context, child) {
        final v = _in.value;
        // Opacity follows the curve without its overshoot.
        final t = _curve.transform(v);
        final blur = _digitBlur * (1 - t).clamp(0.0, 1.0);
        return Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, _digitDrop * size * (1 - t)),
            child: Transform.scale(
              scale: _digitScale + (1 - _digitScale) * t,
              child: ImageFiltered(
                enabled: blur > 0,
                imageFilter: ui.ImageFilter.blur(
                  sigmaX: blur,
                  sigmaY: blur,
                  tileMode: TileMode.decal,
                ),
                child: child,
              ),
            ),
          ),
        );
      },
      child: Text(widget.digit),
    );
  }
}

/// `.x-leave`: sinks to 94 % into a blur and fades. Takes no touches once
/// leaving.
class _Leave extends StatelessWidget {
  const _Leave({required this.t, required this.leaving, required this.child});

  final Animation<double> t;
  final bool leaving;
  final Widget child;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    ignoring: leaving,
    child: AnimatedBuilder(
      animation: t,
      builder: (context, child) {
        final v = _leaveCurve.transform(t.value);
        final blur = _leaveBlur * v;
        return Opacity(
          opacity: 1 - v,
          child: Transform.scale(
            scale: 1 - (1 - _leaveScale) * v,
            child: ImageFiltered(
              enabled: blur > 0,
              imageFilter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
              child: child,
            ),
          ),
        );
      },
      child: child,
    ),
  );
}

/// `.x-hint-out`: once [gone], lifts 6 pt into a blur and fades (0.35 s).
class _HintOut extends StatelessWidget {
  const _HintOut({required this.gone, required this.child});

  final bool gone;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(end: gone ? 1 : 0),
      duration: gone && !reduced ? _hintOut : Duration.zero,
      curve: const Cubic(0.25, 0.1, 0.25, 1),
      builder: (context, v, child) {
        final blur = _digitBlur * v;
        return Opacity(
          opacity: 1 - v,
          child: Transform.translate(
            offset: Offset(0, -_hintOutLift * v),
            child: ImageFiltered(
              enabled: blur > 0,
              imageFilter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
              child: child,
            ),
          ),
        );
      },
      child: child,
    );
  }
}

/// `.x-hint-in`: rises 8 pt out of a blur (0.6 s, after 0.2 s).
class _HintIn extends StatefulWidget {
  const _HintIn({required this.child});

  final Widget child;

  @override
  State<_HintIn> createState() => _HintInState();
}

class _HintInState extends State<_HintIn> with SingleTickerProviderStateMixin {
  late final AnimationController _in = AnimationController(
    vsync: this,
    duration: _hintIn,
  );
  Timer? _start;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (MediaQuery.disableAnimationsOf(context)) {
        _in.value = 1;
      } else {
        _start = Timer(_hintInDelay, () {
          if (mounted) _in.forward().ignore();
        });
      }
    });
  }

  @override
  void dispose() {
    _start?.cancel();
    _in.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _in,
    builder: (context, child) {
      final t = AppMotion.easeOut.transform(_in.value);
      final blur = _digitBlur * (1 - t);
      return Opacity(
        opacity: t.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, _hintInLift * (1 - t)),
          child: ImageFiltered(
            enabled: blur > 0,
            imageFilter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
            child: child,
          ),
        ),
      );
    },
    child: widget.child,
  );
}

/// The result: "Three taps later", the minutes lost counting up, and the
/// snoozes as blocks with their times, building up in turn.
class _Result extends StatelessWidget {
  const _Result({
    required this.snoozes,
    required this.lost,
    required this.onBack,
    required this.onNext,
    required this.onReplay,
    super.key,
  });

  final int snoozes;
  final int lost;
  final VoidCallback onBack;
  final VoidCallback onNext;
  final VoidCallback onReplay;

  static Duration _ms(num ms) => Duration(milliseconds: ms.round());

  @override
  Widget build(BuildContext context) {
    final label = statLabel(context);
    final strings = appLanguage(context);
    return OnboardingScreen(
      children: [
        StepTopBar(progress: 0.14, onBack: onBack, padding: EdgeInsets.zero),
        RiseIn(
          delay: _ms(50),
          duration: const Duration(milliseconds: 700),
          dy: 14,
          blur: 6,
          child: StepKicker(strings.onboarding_snooze_result_kicker, top: 30),
        ),
        RiseIn(
          delay: _ms(150),
          duration: const Duration(milliseconds: 700),
          dy: 14,
          blur: 6,
          child: Padding(
            padding: REdgeInsets.only(top: 10),
            child: Semantics(
              label: strings.onboarding_snooze_lost(lost),
              excludeSemantics: true,
              child: Text.rich(
                TextSpan(
                  text: '$lost',
                  children: [
                    statUnit(context, strings.onboarding_snooze_min_unit, 28),
                  ],
                ),
                textAlign: TextAlign.center,
                style: statNum(
                  context,
                  120,
                  letterSpacing: -7,
                  color: AppColor.white,
                ),
              ),
            ),
          ),
        ),
        RiseIn(
          delay: _ms(550),
          duration: const Duration(milliseconds: 700),
          dy: 14,
          blur: 6,
          child: StepTitle(
            marked(strings.onboarding_snooze_result_title),
            top: 10,
          ),
        ),
        RiseIn(
          delay: _ms(750),
          duration: const Duration(milliseconds: 700),
          dy: 14,
          blur: 6,
          child: Padding(
            padding: REdgeInsets.only(top: 28),
            child: OnboardingCard(
              padding: REdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    spacing: 4.w,
                    children: [
                      for (var i = 0; i < snoozes; i++)
                        Expanded(
                          child: _Seg(
                            color: _segShades[i],
                            delay: _ms(950 + i * 140),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      for (final (i, t)
                          in SnoozeDemoScreen.times.take(snoozes + 1).indexed)
                        RiseIn(
                          delay: _ms(950 + i * 120),
                          duration: const Duration(milliseconds: 700),
                          dy: 14,
                          blur: 6,
                          child: Text(t, style: label),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        OnboardingCta(
          children: [
            RiseIn(
              delay: _ms(1350),
              duration: const Duration(milliseconds: 700),
              dy: 14,
              blur: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 2.h,
                children: [
                  PillButton(
                    label: strings.common_continue,
                    enabled: true,
                    onPressed: onNext,
                  ),
                  GhostButton(
                    label: strings.onboarding_snooze_replay,
                    color: AppColor.white,
                    onPressed: onReplay,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// `.x-seg`: one snooze, growing in from the left (`fxSeg`).
class _Seg extends StatefulWidget {
  const _Seg({required this.color, required this.delay});

  final Color color;
  final Duration delay;

  @override
  State<_Seg> createState() => _SegState();
}

class _SegState extends State<_Seg> with SingleTickerProviderStateMixin {
  late final AnimationController _in = AnimationController(
    vsync: this,
    duration: _riseDuration,
  );
  Timer? _start;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (MediaQuery.disableAnimationsOf(context)) {
        _in.value = 1;
      } else {
        _start = Timer(widget.delay, () {
          if (mounted) _in.forward().ignore();
        });
      }
    });
  }

  @override
  void dispose() {
    _start?.cancel();
    _in.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _in,
    builder: (context, child) {
      final t = AppMotion.easeOut.transform(_in.value);
      return Opacity(
        opacity: t.clamp(0.0, 1.0),
        child: Transform(
          alignment: Alignment.centerLeft,
          transform: Matrix4.diagonal3Values(
            _segFrom + (1 - _segFrom) * t,
            1,
            1,
          ),
          child: child,
        ),
      );
    },
    child: SizedBox(
      height: 44.h,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.all(Radius.circular(12.r)),
        ),
      ),
    ),
  );
}
