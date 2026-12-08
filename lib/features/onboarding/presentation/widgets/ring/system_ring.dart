import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/main.dart';
import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/core/theme/app_color.dart';

import 'dart:async';

import 'package:eala/core/theme/css_shadow.dart';
import 'package:eala/features/onboarding/presentation/widgets/ring/island_lock.dart';
import 'package:eala/features/onboarding/presentation/widgets/ring/ring_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/ring/ring_motion.dart';
import 'package:eala/features/onboarding/presentation/widgets/ring/ringing_glyph.dart';
import 'package:eala/features/onboarding/presentation/widgets/ring/slide_to_stop.dart';
import 'package:flutter/widgets.dart';

export 'package:eala/features/onboarding/presentation/widgets/ring/island_lock.dart'
    show IslandLock;
export 'package:eala/features/onboarding/presentation/widgets/ring/ringing_glyph.dart'
    show RingingGlyph;
export 'package:eala/features/onboarding/presentation/widgets/ring/slide_to_stop.dart'
    show SlideToStop;

const _ringDimButton = 0.35;
const _ringDimButtonFade = Duration(milliseconds: 600);
const _slideWake = Duration(milliseconds: 1600);
const _slideWakeDelay = Duration(milliseconds: 150);
const _slideWakeTimes = 2;
const _ringDimSlideFade = Duration(milliseconds: 700);
const _slideWakeSpread = 16.0;
const _ringDimSlide = 0.3;

/// The ring as iOS draws it (`SystemRing.jsx`). Eala rings through AlarmKit,
/// so this screen is the system's: what an app may choose is the [title],
/// the tint and the one named [button]. Ported as a dev fake (the real build
/// shows AlarmKit's screen) and for onboarding's demo of the alarm the person
/// already has.
///
/// - [button] opens Eala ([onOpen]); null draws only slide to stop.
/// - slide to stop silences it for good ([onStop]).
/// - [unlocking]: Face ID is running; nothing can be pressed.
/// - Onboarding's demo: [beckon] (the button breathes and a ring leaves its
///   edge), [buttonLocked] / [slideLocked] (shown but not pressable),
///   [nudge] (the knob peeks along the track until touched), and
///   [clockChild] drawn in place of [clock] ([clock] still sets the size).
///   With [dimLocked] (fresh.css `.x-ring`) a locked slider shows at 30 %
///   and grey; [opened] (`.is-open`) dims the locked button to 35 % and
///   wakes the slider with two orange rings.
///
/// The prototype's `tone` is not ported: both tones are the same tint.
class SystemRing extends StatelessWidget {
  const SystemRing({
    required this.title,
    required this.clock,
    required this.onOpen,
    required this.onStop,
    super.key,
    this.button,
    this.unlocking = false,
    this.buttonLocked = false,
    this.slideLocked = false,
    this.nudge = false,
    this.beckon = false,
    this.clockChild,
    this.dimLocked = false,
    this.opened = false,
  });

  final String title;
  final String clock;
  final String? button;
  final VoidCallback onOpen;
  final VoidCallback onStop;
  final bool unlocking;
  final bool buttonLocked;
  final bool slideLocked;
  final bool nudge;
  final bool beckon;
  final Widget? clockChild;
  final bool dimLocked;
  final bool opened;

  /// The button and the slider are the same height.
  static const double control = 112;

  /// The title and clock sit in the upper third, from this far down.
  static const double contentTop = 150;

  /// The clock's style: as large as its width allows, smaller at 4 digits.
  static TextStyle clockStyle(BuildContext context, String clock) {
    final four = clock.replaceAll(RegExp(r'\D'), '').length >= 4;
    return appTheme(context).textTheme.bodyMedium!
        .copyWith(
          fontSize: (four ? 134 : 172).spMin,
          fontWeight: Dimension.textSemiBold,
          letterSpacing: four ? -5 : -4,
          height: 1,
          fontFeatures: const [FontFeature.tabularFigures()],
          color: AppColor.white,
        )
        .system;
  }

  @override
  Widget build(BuildContext context) {
    final insets = MediaQuery.paddingOf(context);
    final label = button;
    final clockText = clockStyle(context, clock);
    final slider = SlideToStop(
      onStop: onStop,
      disabled: unlocking,
      locked: slideLocked,
      nudge: nudge,
    );
    return RingFadeIn(
      child: ColoredBox(
        color: AppColor.onPrimary,
        child: Stack(
          children: [
            Positioned(
              top: IslandLock.top,
              left: 0,
              right: 0,
              child: Center(child: IslandLock(unlocking: unlocking)),
            ),
            Padding(
              padding: REdgeInsets.symmetric(horizontal: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Padding(
                      padding: REdgeInsets.only(top: contentTop),
                      child: Column(
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 12.w,
                            children: [
                              const RingingGlyph(size: 36),
                              Flexible(
                                child: RingSwap(
                                  text: title,
                                  style: appTheme(context).textTheme.bodyMedium!
                                      .copyWith(
                                        fontSize: 36.spMin,
                                        fontWeight: Dimension.textMedium,
                                        letterSpacing: -0.4,
                                        color: AppColor.ringTitle,
                                      )
                                      .system,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 22.h),
                          DefaultTextStyle(
                            style: clockText,
                            softWrap: false,
                            overflow: TextOverflow.visible,
                            child:
                                clockChild ??
                                Text(
                                  clock,
                                  style: clockText,
                                  softWrap: false,
                                  overflow: TextOverflow.visible,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (label != null) ...[
                    AnimatedOpacity(
                      opacity: opened && buttonLocked ? _ringDimButton : 1,
                      duration: AppMotion.resolve(context, _ringDimButtonFade),
                      curve: AppMotion.cssEase,
                      child: RingButton(
                        label: label,
                        locked: buttonLocked,
                        disabled: unlocking,
                        beckon: beckon,
                        onTap: onOpen,
                      ),
                    ),
                    SizedBox(height: 30.h),
                  ],
                  // Only onboarding's demo (which never changes
                  // [dimLocked]) pays for the dimming layers.
                  if (dimLocked)
                    _SlideDemo(dim: slideLocked, wake: opened, child: slider)
                  else
                    slider,
                  SizedBox(height: insets.bottom + 50),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// fresh.css `.x-ring` on the slider: 30 % and grey while [dim]; when
/// [wake] turns on, two orange rings leave its edge.
class _SlideDemo extends StatefulWidget {
  const _SlideDemo({
    required this.dim,
    required this.wake,
    required this.child,
  });

  final bool dim;
  final bool wake;
  final Widget child;

  @override
  State<_SlideDemo> createState() => _SlideDemoState();
}

class _SlideDemoState extends State<_SlideDemo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _wake = AnimationController(
    vsync: this,
    duration: _slideWake,
  );
  Timer? _start;

  @override
  void initState() {
    super.initState();
    if (widget.wake) _schedule();
  }

  @override
  void didUpdateWidget(_SlideDemo old) {
    super.didUpdateWidget(old);
    if (widget.wake && !old.wake) _schedule();
    if (!widget.wake && old.wake) {
      _start?.cancel();
      _wake.reset();
    }
  }

  void _schedule() {
    if (MediaQuery.disableAnimationsOf(context)) return;
    _start?.cancel();
    _start = Timer(_slideWakeDelay, () {
      if (!mounted) return;
      _wake.repeat(count: _slideWakeTimes).whenComplete(() {
        if (mounted) _wake.reset();
      }).ignore();
    });
  }

  @override
  void dispose() {
    _start?.cancel();
    _wake.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fade = AppMotion.resolve(context, _ringDimSlideFade);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _wake,
            builder: (context, _) {
              if (!_wake.isAnimating) return const SizedBox.shrink();
              final t = AppMotion.easeOut.transform(_wake.value);
              return DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(SystemRing.control / 2),
                  boxShadow: [
                    cssShadow(
                      AppColor.slideWakeColor.withValues(
                        alpha: AppColor.slideWakeColor.a * (1 - t),
                      ),
                      spread: _slideWakeSpread * t,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        AnimatedOpacity(
          opacity: widget.dim ? _ringDimSlide : 1,
          duration: fade,
          curve: AppMotion.easeOut,
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: widget.dim ? 0 : 1),
            duration: fade,
            curve: AppMotion.cssEase,
            builder: (context, saturation, child) => ColorFiltered(
              colorFilter: ColorFilter.matrix(
                _saturateBrightness(saturation, 1),
              ),
              child: child,
            ),
            child: widget.child,
          ),
        ),
      ],
    );
  }
}

/// A CSS `saturate(s) brightness(b)` filter as a colour matrix.
List<double> _saturateBrightness(double s, double b) {
  final m = [
    0.213 + 0.787 * s,
    0.715 - 0.715 * s,
    0.072 - 0.072 * s,
    0.213 - 0.213 * s,
    0.715 + 0.285 * s,
    0.072 - 0.072 * s,
    0.213 - 0.213 * s,
    0.715 - 0.715 * s,
    0.072 + 0.928 * s,
  ];
  return [
    m[0] * b,
    m[1] * b,
    m[2] * b,
    0,
    0,
    m[3] * b,
    m[4] * b,
    m[5] * b,
    0,
    0,
    m[6] * b,
    m[7] * b,
    m[8] * b,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
  ];
}
