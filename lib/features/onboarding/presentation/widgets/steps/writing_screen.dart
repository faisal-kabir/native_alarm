import 'package:flutter/services.dart';
import 'package:eala/core/widgets/check_circle.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/main.dart';

import 'dart:async';
import 'dart:math' as math;

import 'package:eala/core/theme/css_shadow.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/features/onboarding/presentation/widgets/confetti.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/widgets.dart';

const _writingFill = Duration(seconds: 2);
const _holdTime = Duration(seconds: 2);
const _thumpTime = Duration(milliseconds: 600);
const _writingFillCurve = Curves.easeInOutQuad;
const _writingFillDelay = Duration(milliseconds: 450);
const _writingSteps = [0.333, 0.666, 0.999];
const _holdDrain = Duration(milliseconds: 380);
const _holdDrainCurve = Curves.easeOutCubic;
const _promiseBuzzGap = Duration(milliseconds: 54);
const _promised = Duration(milliseconds: 1600);
const _thumpCurve = Cubic(0.2, 0.8, 0.2, 1);
const _thumpPeak = 0.35;
const _thumpMax = 1.014;
const _writingRing = 150.0;
const _writingRowHeight = 50.0;
const _buttonHeight = 56.0;
const _holdScale = 0.975;
const _freshShadow = Duration(milliseconds: 350);
const _full = Radius.circular(999);
const _holdRingSpread = 6.0;
const _holdGlowBlur = 44.0;

/// Act3.jsx `Writing` (13): the first message being written, a ring filling
/// to 100 % and three steps ticking off, while they hold a button for two
/// seconds to promise to get up. The promise bursts into confetti and moves
/// on by itself.
class WritingScreen extends StatefulWidget {
  const WritingScreen({
    required this.onNext,
    required this.noted,
    required this.kept,
    required this.voice,
    this.random,
    super.key,
  });

  final VoidCallback onNext;

  /// The three steps' words: the goal ("Fitness, noted"), their why
  /// ("\"…\", kept") and the voice ("Recording in Astra's voice").
  final String noted;
  final String kept;
  final String voice;

  /// The confetti's dice (tests pass a seeded one).
  final math.Random? random;

  @override
  State<WritingScreen> createState() => _WritingScreenState();
}

class _WritingScreenState extends State<WritingScreen>
    with TickerProviderStateMixin {
  late final AnimationController _fill = AnimationController(
    vsync: this,
    duration: _writingFill,
  )..addListener(_tick);
  late final AnimationController _hold = AnimationController(
    vsync: this,
    duration: _holdTime,
  )..addStatusListener(_held);
  late final AnimationController _thump = AnimationController(
    vsync: this,
    duration: _thumpTime,
  );
  final _ticked = [false, false, false];
  final _timers = <Timer>[];
  bool _holding = false;
  bool _done = false;
  List<ConfettiBit> _bits = const [];

  double get _progress => _writingFillCurve.transform(_fill.value);

  @override
  void initState() {
    super.initState();
    _timers.add(Timer(_writingFillDelay, () => _fill.forward().ignore()));
  }

  @override
  void dispose() {
    for (final t in _timers) {
      t.cancel();
    }
    _fill.dispose();
    _hold.dispose();
    _thump.dispose();
    super.dispose();
  }

  /// A light tick as each step completes.
  void _tick() {
    final p = _progress;
    for (final (i, at) in _writingSteps.indexed) {
      if (p >= at && !_ticked[i]) {
        _ticked[i] = true;
        HapticFeedback.lightImpact().ignore();
      }
    }
  }

  void _held(AnimationStatus status) {
    if (status == AnimationStatus.completed && _holding) _complete();
  }

  void _down() {
    if (_done) return;
    HapticFeedback.lightImpact().ignore();
    setState(() => _holding = true);
    // Picks up from wherever a drain left it.
    _hold.forward().ignore();
  }

  void _up() {
    if (_done || !_holding) return;
    setState(() => _holding = false);
    _hold.animateBack(0, duration: _holdDrain, curve: _holdDrainCurve).ignore();
  }

  void _complete() {
    HapticFeedback.mediumImpact().ignore();
    _timers
      ..add(Timer(_promiseBuzzGap, HapticFeedback.mediumImpact))
      ..add(Timer(_promised, widget.onNext));
    setState(() {
      _done = true;
      _holding = false;
      _bits = ConfettiBit.burst(widget.random ?? math.Random());
    });
    if (!MediaQuery.disableAnimationsOf(context)) {
      _thump.forward().ignore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final row = appTheme(context).textTheme.bodyMedium!
        .copyWith(fontSize: 15.spMin, fontWeight: Dimension.textRegular)
        .inter;
    return Stack(
      children: [
        AnimatedBuilder(
          animation: _thump,
          builder: (context, child) =>
              Transform.scale(scale: _thumpScale(_thump.value), child: child),
          child: OnboardingScreen(
            bloom: const Bloom(tone: BloomTone.dusk),
            children: [
              SizedBox(height: 24.h),
              Center(
                child: AnimatedBuilder(
                  animation: _fill,
                  builder: (context, _) => _Ring(progress: _progress),
                ),
              ),
              StepTitle(
                marked(appLanguage(context).onboarding_writing_title),
                top: 28,
              ),
              StepSub(appLanguage(context).onboarding_writing_sub),
              SizedBox(height: 24.h),
              OnboardingCard(
                padding: REdgeInsets.symmetric(horizontal: 18, vertical: 6),
                child: AnimatedBuilder(
                  animation: _fill,
                  builder: (context, _) {
                    final p = _progress;
                    bool on(int i) => p >= _writingSteps[i];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _Step(
                          on: on(0),
                          checkSize: 11,
                          style: row.copyWith(color: AppColor.white),
                          text: widget.noted,
                        ),
                        _Step(
                          on: on(1),
                          checkSize: 11,
                          ruled: true,
                          style: row.copyWith(color: AppColor.white),
                          text: widget.kept,
                        ),
                        _Step(
                          on: on(2),
                          ruled: true,
                          style: row.copyWith(color: AppColor.textGrey),
                          text: widget.voice,
                        ),
                      ],
                    );
                  },
                ),
              ),
              SizedBox(height: 14.h),
              OnboardingCard(
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  spacing: 6.h,
                  children: [
                    Text(
                      appLanguage(context).onboarding_writing_promise_label,
                      textAlign: TextAlign.center,
                      style: statLabel(context),
                    ),
                    Text(
                      appLanguage(context).onboarding_writing_promise,
                      textAlign: TextAlign.center,
                      style: appTheme(context).textTheme.bodyMedium!
                          .copyWith(
                            fontSize: 20.spMin,
                            fontWeight: Dimension.textSemiBold,
                            height: 26 / 20,
                            color: AppColor.white,
                          )
                          .inter,
                    ),
                  ],
                ),
              ),
              OnboardingCta(
                children: [
                  AnimatedBuilder(
                    animation: _hold,
                    builder: (context, _) => _HoldButton(
                      fill: _hold.value,
                      holding: _holding,
                      done: _done,
                      onDown: _down,
                      onUp: _up,
                    ),
                  ),
                  StepSource(
                    appLanguage(context).onboarding_writing_source,
                    top: 10,
                  ),
                ],
              ),
            ],
          ),
        ),
        if (_done) Positioned.fill(child: Confetti(bits: _bits)),
      ],
    );
  }

  /// `fxThump`: up to its peak at 35 %, back by the end, on its curve.
  static double _thumpScale(double t) {
    if (t <= 0 || t >= 1) return 1;
    final e = _thumpCurve.transform(t);
    const peak = _thumpPeak;
    const grow = _thumpMax - 1;
    return e < peak ? 1 + grow * e / peak : 1 + grow * (1 - e) / (1 - peak);
  }
}

/// The progress ring: a white 10 % track, the accent arc from the top with
/// round caps, and the percentage in the middle.
class _Ring extends StatelessWidget {
  const _Ring({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: appLanguage(context).onboarding_writing_progress,
      value: '${(progress * 100).round()}%',
      child: SizedBox.square(
        dimension: _writingRing.r,
        child: CustomPaint(
          painter: _RingPainter(progress, AppColor.primary),
          child: Center(
            child: ExcludeSemantics(
              child: Text.rich(
                TextSpan(
                  text: '${(progress * 100).round()}',
                  children: [statUnit(context, '%', 20)],
                ),
                style: statNum(context, 48, color: AppColor.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter(this.progress, this.color);

  final double progress;
  final Color color;

  /// The prototype's `RING`: the dash length of a full turn.
  static const _turn = 553.0;

  @override
  void paint(Canvas canvas, Size size) {
    // The 200 viewBox, radius 88, stroke 10.
    final k = size.width / 200;
    final centre = size.center(Offset.zero);
    final radius = 88 * k;
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10 * k
      ..color = AppColor.progressTrack;
    canvas.drawCircle(centre, radius, stroke);
    final dash = double.parse((progress * _turn).toStringAsFixed(1));
    final sweep = math.min(dash / (2 * math.pi * 88), 1) * 2 * math.pi;
    stroke
      ..color = color
      ..strokeCap = StrokeCap.round;
    if (sweep <= 0) {
      // A dash of no length still draws its round cap: a dot at the top.
      canvas.drawCircle(
        centre - Offset(0, radius),
        5 * k,
        Paint()..color = color,
      );
      return;
    }
    canvas.drawArc(
      Rect.fromCircle(center: centre, radius: radius),
      -math.pi / 2,
      sweep,
      false,
      stroke,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.color != color;
}

/// One step in the card: a check and its words, 50 tall, ruled above.
class _Step extends StatelessWidget {
  const _Step({
    required this.on,
    required this.text,
    required this.style,
    this.checkSize = 12,
    this.ruled = false,
  });

  final bool on;
  final String text;
  final TextStyle style;
  final double checkSize;
  final bool ruled;

  @override
  Widget build(BuildContext context) => Container(
    height: _writingRowHeight.h + (ruled ? 1 : 0),
    padding: REdgeInsets.only(top: ruled ? 1 : 0),
    decoration: ruled
        ? const BoxDecoration(
            border: Border(top: BorderSide(color: AppColor.offerSheetEdge)),
          )
        : null,
    child: Semantics(
      checked: on,
      child: Row(
        spacing: 12.w,
        children: [
          CheckCircle(
            on: on,
            size: 24,
            iconSize: checkSize,
            color: AppColor.white,
            ringColor: AppColor.pickRing,
          ),
          // A long line (the user's own words) wraps inside the row.
          Expanded(child: Text(text, style: style)),
        ],
      ),
    ),
  );
}

/// `.x-hold`: the button held to promise. Raised grey with an orange edge,
/// filling orange from the left as it is held; 97.5 % while held; glowing
/// once done. Content-box like the prototype: its 1 pt edge makes it 352
/// wide, 2 past the column.
class _HoldButton extends StatelessWidget {
  const _HoldButton({
    required this.fill,
    required this.holding,
    required this.done,
    required this.onDown,
    required this.onUp,
  });

  final double fill;
  final bool holding;
  final bool done;
  final VoidCallback onDown;
  final VoidCallback onUp;

  @override
  Widget build(BuildContext context) {
    const height = _buttonHeight + 2;
    final label = done
        ? appLanguage(context).onboarding_writing_promised
        : appLanguage(context).onboarding_writing_hold;
    return SizedBox(
      height: height,
      child: LayoutBuilder(
        builder: (context, box) => OverflowBox(
          alignment: Alignment.centerLeft,
          minWidth: box.maxWidth + 2,
          maxWidth: box.maxWidth + 2,
          child: Semantics(
            button: true,
            label: label,
            excludeSemantics: true,
            child: Listener(
              onPointerDown: (_) => onDown(),
              onPointerUp: (_) => onUp(),
              onPointerCancel: (_) => onUp(),
              onPointerMove: (e) {
                // `pointerleave`: sliding off lets go.
                final size = context.size;
                if (size != null &&
                    !(Offset.zero & size).contains(e.localPosition)) {
                  onUp();
                }
              },
              child: AnimatedScale(
                scale: holding ? _holdScale : 1,
                duration: AppMotion.resolve(context, AppMotion.press),
                curve: AppMotion.pressCurve,
                child: AnimatedContainer(
                  duration: AppMotion.resolve(context, _freshShadow),
                  curve: AppMotion.cssEase,
                  decoration: BoxDecoration(
                    color: AppColor.cardColor,
                    border: Border.all(color: AppColor.holdEdge),
                    borderRadius: const BorderRadius.all(_full),
                    boxShadow: done
                        ? [
                            cssShadow(
                              AppColor.alarmLit,
                              spread: _holdRingSpread,
                            ),
                            cssShadow(AppColor.holdGlow, blur: _holdGlowBlur),
                          ]
                        : [
                            cssShadow(AppColor.transparent),
                            cssShadow(AppColor.transparent),
                          ],
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(_full),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: FractionallySizedBox(
                            widthFactor: fill,
                            heightFactor: 1,
                            child: ColoredBox(color: AppColor.primary),
                          ),
                        ),
                        Center(
                          child: Text(
                            label,
                            style: appTheme(context).textTheme.bodyMedium!
                                .copyWith(
                                  fontSize: 17.spMin,
                                  fontWeight: Dimension.textSemiBold,
                                  color: done
                                      ? AppColor.onPrimary
                                      : AppColor.white,
                                )
                                .inter,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
