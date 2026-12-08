import 'package:eala/core/widgets/rise_in.dart';
import 'package:flutter/services.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/features/onboarding/presentation/widgets/alarm_clock_icon.dart';
import 'package:eala/gen/assets.gen.dart';
import 'package:eala/core/widgets/app_svg_icon.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/main.dart';

import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:eala/features/create_alarm/domain/entities/alarm_draft.dart';
import 'package:eala/features/onboarding/presentation/widgets/act3_badges.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/widgets.dart';

const _silentBeat = Duration(milliseconds: 900);
const _ringBeat = Duration(milliseconds: 1700);
const _ringBuzzGap = Duration(milliseconds: 60);
const _demoRowHeight = 56.0;
const _alarmLight = Duration(milliseconds: 500);
const _demoIconFade = Duration(milliseconds: 450);
const _demoIcon = 30.0;
const _demoIconRadius = 9.0;
const _slashDelay = Duration(milliseconds: 100);
const _slashDraw = Duration(milliseconds: 450);
const _shake = Duration(milliseconds: 500);
const _shakeTimes = 2;
const _shakeAngles = [0.0, -16.0, 14.0, -10.0, 6.0, 0.0];
const _statusIn = Duration(milliseconds: 600);
const _statusBlur = 4.0;
const _statusShift = 8.0;
const _toggleTrack = Duration(milliseconds: 250);
const _full = Radius.circular(999);
const _toggleKnob = Duration(milliseconds: 280);
const _toggleKnobCurve = Cubic(0.2, 0.8, 0.2, 1);

/// Act3.jsx `AlarmAccess` (15): why Eala needs alarms, then the system's
/// question. The card plays its point by itself, once: Silent switches on,
/// then the alarm below lights and rings anyway. Declining blocks nothing:
/// one line says what it means and Continue moves on.
class AlarmAccessScreen extends StatefulWidget {
  const AlarmAccessScreen({
    required this.wake,
    required this.onAllow,
    required this.onSkip,
    required this.ask,
    super.key,
  });

  final AlarmTime wake;
  final VoidCallback onAllow;
  final VoidCallback onSkip;

  /// The system's own prompt (AlarmKit), true when allowed.
  final Future<bool> Function() ask;

  @override
  State<AlarmAccessScreen> createState() => _AlarmAccessScreenState();
}

class _AlarmAccessScreenState extends State<AlarmAccessScreen> {
  final _timers = <Timer>[];

  /// 0 still · 1 Silent on · 2 still rings.
  int _beat = 0;
  bool _denied = false;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _beat = 2;
      return;
    }
    _timers
      ..add(
        Timer(_silentBeat, () {
          setState(() => _beat = 1);
          HapticFeedback.lightImpact().ignore();
        }),
      )
      ..add(
        Timer(_ringBeat, () {
          setState(() => _beat = 2);
          HapticFeedback.lightImpact().ignore();
          _timers.add(Timer(_ringBuzzGap, HapticFeedback.lightImpact));
        }),
      );
  }

  @override
  void dispose() {
    for (final t in _timers) {
      t.cancel();
    }
    super.dispose();
  }

  void _continue() {
    HapticFeedback.lightImpact().ignore();
    if (_denied) {
      widget.onSkip();
    } else {
      unawaited(_askSystem(widget.ask));
    }
  }

  Future<void> _askSystem(Future<bool> Function() ask) async {
    final allowed = await ask();
    if (!mounted) return;
    if (allowed) {
      widget.onAllow();
    } else {
      setState(() => _denied = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final row = appTheme(context).textTheme.bodyMedium!
        .copyWith(fontSize: 16.spMin, fontWeight: Dimension.textRegular)
        .inter;
    final lit = _beat >= 2;
    final strings = appLanguage(context);
    return OnboardingScreen(
      bloom: const Bloom(tone: BloomTone.cool),
      children: [
        StepTopBar(progress: 0.86, padding: EdgeInsets.zero),
        SizedBox(height: 60.h),
        const Act3BadgeView(Act3Badge.bell),
        StepKicker(strings.onboarding_alarm_kicker),
        StepTitle(marked(strings.onboarding_alarm_title)),
        StepSub(strings.onboarding_alarm_sub),
        SizedBox(height: 28.h),
        Semantics(
          label: strings.onboarding_alarm_card,
          excludeSemantics: true,
          child: OnboardingCard(
            padding: REdgeInsets.symmetric(horizontal: 18, vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: _demoRowHeight.h,
                  child: Row(
                    children: [
                      _DemoIcon(
                        color: _beat >= 1
                            ? AppColor.silentOn
                            : AppColor.surfaceSecondary,
                        ink: _beat >= 1 ? AppColor.white : AppColor.textGrey,
                        child: _SilentGlyph(slashed: _beat >= 1),
                      ),
                      SizedBox(width: 12.w),
                      Text(
                        strings.onboarding_alarm_silent,
                        style: row.copyWith(color: AppColor.white),
                      ),
                      const Spacer(),
                      _DemoToggle(on: _beat >= 1),
                    ],
                  ),
                ),
                Container(
                  height: _demoRowHeight.h + 1,
                  padding: REdgeInsets.only(top: 1),
                  decoration: const BoxDecoration(
                    border: Border(
                      top: BorderSide(color: AppColor.offerSheetEdge),
                    ),
                  ),
                  child: AnimatedDefaultTextStyle(
                    duration: AppMotion.resolve(context, _alarmLight),
                    curve: AppMotion.cssEase,
                    style: row.copyWith(
                      color: lit ? AppColor.white : AppColor.textGrey,
                    ),
                    child: Row(
                      children: [
                        _DemoIcon(
                          color: lit
                              ? AppColor.alarmLit
                              : AppColor.surfaceSecondary,
                          ink: lit ? AppColor.primary : AppColor.textGrey,
                          child: _Shake(
                            ringing: lit && !_denied,
                            child: AlarmClockIcon(size: 18.r),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Text(strings.onboarding_alarm_yours(widget.wake.clock)),
                        const Spacer(),
                        _Status(on: lit, denied: _denied),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_denied)
          RiseIn(
            duration: const Duration(milliseconds: 700),
            dy: 14,
            blur: 6,
            child: StepSource(strings.onboarding_alarm_denied, top: 16),
          ),
        OnboardingCta(
          children: [
            PillButton(
              label: strings.common_continue,
              enabled: true,
              onPressed: _continue,
            ),
          ],
        ),
      ],
    );
  }
}

/// `.x-sd-icon`: a 30 pt rounded square, its colours easing (0.45 s).
class _DemoIcon extends StatelessWidget {
  const _DemoIcon({
    required this.color,
    required this.ink,
    required this.child,
  });

  final Color color;
  final Color ink;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.resolve(context, _demoIconFade);
    return AnimatedContainer(
      duration: duration,
      curve: AppMotion.cssEase,
      width: _demoIcon.w,
      height: _demoIcon.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.all(Radius.circular(_demoIconRadius.r)),
      ),
      child: TweenAnimationBuilder<Color?>(
        tween: ColorTween(end: ink),
        duration: duration,
        curve: AppMotion.cssEase,
        builder: (context, ink, child) => IconTheme(
          data: IconThemeData(color: ink),
          child: child!,
        ),
        child: child,
      ),
    );
  }
}

/// Silent mode's bell, with its slash drawn across from the top left
/// (0.45 s, 0.1 s late).
class _SilentGlyph extends StatelessWidget {
  const _SilentGlyph({required this.slashed});

  final bool slashed;

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    return Stack(
      children: [
        AppSvgIcon(Assets.icons.settings.bell, size: 18.r),
        TweenAnimationBuilder<double>(
          tween: Tween(end: slashed ? 1 : 0),
          duration: reduced ? Duration.zero : _slashDelay + _slashDraw,
          curve: Interval(
            reduced
                ? 0
                : _slashDelay.inMicroseconds /
                      (_slashDelay + _slashDraw).inMicroseconds,
            1,
            curve: AppMotion.cssEase,
          ),
          builder: (context, drawn, child) =>
              ClipRect(clipper: _Reveal(drawn), child: child),
          child: AppSvgIcon(Assets.icons.onboarding.slash, size: 18.r),
        ),
      ],
    );
  }
}

/// The top-left [part] of a box: the slash runs corner to corner, so this
/// draws that much of it.
class _Reveal extends CustomClipper<Rect> {
  const _Reveal(this.part);

  final double part;

  @override
  Rect getClip(Size size) =>
      Rect.fromLTWH(0, 0, size.width * part, size.height * part);

  @override
  bool shouldReclip(_Reveal old) => old.part != part;
}

/// `fxShake`: the alarm rocks twice when it rings, about a point just
/// above its middle.
class _Shake extends StatefulWidget {
  const _Shake({required this.ringing, required this.child});

  final bool ringing;
  final Widget child;

  @override
  State<_Shake> createState() => _ShakeState();
}

class _ShakeState extends State<_Shake> with SingleTickerProviderStateMixin {
  late final AnimationController _t = AnimationController(
    vsync: this,
    duration: _shake * _shakeTimes,
  );

  @override
  void didUpdateWidget(_Shake old) {
    super.didUpdateWidget(old);
    if (widget.ringing && !old.ringing) {
      if (!MediaQuery.disableAnimationsOf(context)) {
        _t.forward(from: 0).ignore();
      }
    } else if (!widget.ringing) {
      _t.value = 0;
    }
  }

  @override
  void dispose() {
    _t.dispose();
    super.dispose();
  }

  /// The angle (degrees) at [t] through both shakes: each keyframe step
  /// eased in-out.
  static double _angle(double t) {
    if (t <= 0 || t >= 1) return 0;
    final k = (t * _shakeTimes) % 1;
    const a = _shakeAngles;
    final steps = a.length - 1;
    final i = math.min((k * steps).floor(), steps - 1);
    final u = AppMotion.framerEaseInOut.transform(k * steps - i);
    return ui.lerpDouble(a[i], a[i + 1], u)!;
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _t,
    builder: (context, child) => Transform.rotate(
      angle: _angle(_t.value) * math.pi / 180,
      alignment: const Alignment(0, -0.1),
      child: child,
    ),
    child: widget.child,
  );
}

/// `.x-sd-status`: "Still rings" in gold (or "Can’t ring" in grey once
/// declined), sliding in from 8 right out of a blur (0.6 s).
class _Status extends StatelessWidget {
  const _Status({required this.on, required this.denied});

  final bool on;
  final bool denied;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: on ? 1 : 0),
      duration: AppMotion.resolve(context, _statusIn),
      builder: (context, t, child) {
        final fade = AppMotion.cssEase.transform(t);
        final slide = AppMotion.easeOut.transform(t);
        final blur = _statusBlur * (1 - fade);
        Widget out = Transform.translate(
          offset: Offset(_statusShift * (1 - slide), 0),
          child: child,
        );
        if (blur > 0.01) {
          out = ImageFiltered(
            imageFilter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
            child: out,
          );
        }
        return Opacity(opacity: fade, child: out);
      },
      child: Text(
        denied
            ? appLanguage(context).onboarding_alarm_cant
            : appLanguage(context).onboarding_alarm_rings,
        style: appTheme(context).textTheme.bodyMedium!
            .copyWith(
              fontSize: 16.spMin,
              fontWeight: Dimension.textSemiBold,
              color: denied ? AppColor.textGrey : AppColor.horizonMid,
            )
            .inter,
      ),
    );
  }
}

/// `.x-tgl`, shown, never touched: iOS's switch without the knob's shadow.
class _DemoToggle extends StatelessWidget {
  const _DemoToggle({required this.on});

  final bool on;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: AnimatedContainer(
        duration: AppMotion.resolve(context, _toggleTrack),
        curve: AppMotion.cssEase,
        width: 51.w,
        height: 31.h,
        padding: REdgeInsets.all(2),
        decoration: BoxDecoration(
          color: on ? AppColor.success : AppColor.toggleOff,
          borderRadius: const BorderRadius.all(_full),
        ),
        child: AnimatedAlign(
          duration: AppMotion.resolve(context, _toggleKnob),
          curve: _toggleKnobCurve,
          alignment: on ? Alignment.centerRight : Alignment.centerLeft,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColor.white,
              shape: BoxShape.circle,
            ),
            child: SizedBox.square(dimension: 27.r),
          ),
        ),
      ),
    );
  }
}
