import 'package:eala/core/widgets/rise_in.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/main.dart';

import 'dart:async';

import 'package:eala/features/alarm/domain/entities/alarm.dart';
import 'package:eala/features/my_alarms/presentation/widgets/alarm_card.dart';
import 'package:eala/features/reasons/domain/entities/reason.dart';
import 'package:eala/features/voice/domain/entities/voice.dart';
import 'package:eala/core/theme/css_shadow.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:eala/features/onboarding/presentation/widgets/blink_caret.dart';
import 'package:flutter/widgets.dart';

const _typeStart = Duration(milliseconds: 900);
const _typeErase = Duration(milliseconds: 24);
const _typeBlank = Duration(milliseconds: 220);
const _typeLetter = Duration(milliseconds: 50);
const _typeSpace = Duration(milliseconds: 40);
const _typeRead = Duration(milliseconds: 2400);
const _clockRadius = 22.0;

/// Act1.jsx `WhyNotWhen` (06): the same 6:30 twice. The phone's alarm says
/// when; Eala's card, its goal typing itself in turn, says why.
class WhyNotWhenScreen extends StatefulWidget {
  const WhyNotWhenScreen({
    required this.onBack,
    required this.onNext,
    required this.goals,
    required this.voices,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onNext;

  /// Seven short goals, each in its own voice; each fits beside the switch.
  final List<String> goals;

  /// The server's voices, one per goal in turn.
  final List<Voice> voices;

  @override
  State<WhyNotWhenScreen> createState() => _WhyNotWhenScreenState();
}

class _WhyNotWhenScreenState extends State<WhyNotWhenScreen> {
  String _text = '';
  int _index = 0;
  bool _typing = false;
  bool _started = false;
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      // Reduced motion: the first goal simply shows.
      _text = widget.goals.first;
    } else {
      _wait(_typeStart, () => _erase(0));
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _wait(Duration d, VoidCallback next) {
    _timer = Timer(d, () {
      if (mounted) next();
    });
  }

  /// Erases the line a letter at a time (each length shown for 24 ms, down
  /// to empty), then shows goal [k]'s face and types it.
  void _erase(int k) {
    setState(() => _typing = true);
    void step(int i) {
      setState(() => _text = _text.substring(0, i));
      _wait(_typeErase, () {
        if (i > 0) {
          step(i - 1);
          return;
        }
        // The face changes with the goal, while the line is empty.
        setState(() => _index = k);
        _wait(_typeBlank, () => _type(k, 1));
      });
    }

    step(_text.length);
  }

  void _type(int k, int i) {
    final goal = widget.goals[k];
    setState(() => _text = goal.substring(0, i));
    final pause =
        _typeLetter + (goal[i - 1] == ' ' ? _typeSpace : Duration.zero);
    if (i < goal.length) {
      _wait(pause, () => _type(k, i + 1));
    } else {
      _wait(pause, () {
        setState(() => _typing = false);
        _wait(_typeRead, () => _erase((k + 1) % widget.goals.length));
      });
    }
  }

  static Duration _ms(int ms) => Duration(milliseconds: ms);
  static void _ignore(bool _) {}
  static void _noop() {}

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final voices = widget.voices;
    final voice = voices.isEmpty ? null : voices[_index % voices.length];
    final strings = appLanguage(context);
    return OnboardingScreen(
      bloom: const Bloom(),
      children: [
        StepTopBar(
          progress: 0.36,
          onBack: widget.onBack,
          padding: EdgeInsets.zero,
        ),
        StepKicker(strings.onboarding_why_kicker, top: 30),
        StepTitle(marked(strings.onboarding_why_title)),
        RiseIn(
          delay: _ms(50),
          duration: const Duration(milliseconds: 600),
          dy: 10,
          blur: 4,
          child: _PairLabel(
            top: 28,
            name: strings.onboarding_why_your_alarm,
            does: [strings.onboarding_why_beeps],
          ),
        ),
        RiseIn(
          delay: _ms(150),
          duration: const Duration(milliseconds: 600),
          dy: 10,
          blur: 4,
          child: const _ClockCard(),
        ),
        RiseIn(
          delay: _ms(500),
          duration: const Duration(milliseconds: 600),
          dy: 10,
          blur: 4,
          child: _PairLabel(
            top: 22,
            name: strings.onboarding_why_eala,
            eala: true,
            does: marked(strings.onboarding_why_speaks),
          ),
        ),
        RiseIn(
          delay: _ms(600),
          duration: const Duration(milliseconds: 600),
          dy: 10,
          blur: 4,
          child: Semantics(
            label: strings.onboarding_why_card,
            excludeSemantics: true,
            child: IgnorePointer(
              child: AlarmCard(
                alarm: Alarm(
                  id: '',
                  enabled: true,
                  time: DateTime(now.year, now.month, now.day, 6, 30),
                  repeatWeekdays: const [1, 2, 3, 4, 5, 6, 7],
                  audioTrackId: '',
                  ringtoneId: '',
                  label: _text,
                ),
                reason: Reason(
                  id: 0,
                  name: _text,
                  lengthSeconds: 0,
                  soundTypeId: 0,
                  voiceId: voice?.id ?? 0,
                  voice: voice,
                ),
                now: now,
                nameTrailing: _typing ? const BlinkCaret() : null,
                onEnabledChanged: _ignore,
                onTap: _noop,
              ),
            ),
          ),
        ),
        OnboardingCta(
          children: [
            StepSource(strings.onboarding_why_source, bottom: 12),
            PillButton(
              label: strings.onboarding_why_build,
              enabled: true,
              onPressed: widget.onNext,
            ),
          ],
        ),
      ],
    );
  }
}

/// `.x-pair-label`: a card's name at the left, what it does at the right
/// (the accent part second), 10 pt above it.
class _PairLabel extends StatelessWidget {
  const _PairLabel({
    required this.top,
    required this.name,
    required this.does,
    this.eala = false,
  });

  final double top;
  final String name;
  final List<String> does;
  final bool eala;

  @override
  Widget build(BuildContext context) {
    final d = appTheme(context).textTheme.bodyMedium!
        .copyWith(
          fontSize: 15.spMin,
          fontWeight: Dimension.textMedium,
          color: AppColor.textGrey,
        )
        .inter;
    return Padding(
      padding: REdgeInsets.fromLTRB(4, top, 4, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        spacing: 12.w,
        children: [
          Text(
            name,
            style: appTheme(context).textTheme.bodyMedium!
                .copyWith(
                  fontSize: 15.spMin,
                  fontWeight: Dimension.textSemiBold,
                  letterSpacing: -0.1,
                  color: eala ? AppColor.white : AppColor.textGrey,
                )
                .inter,
          ),
          Text.rich(
            TextSpan(
              children: [
                for (final (i, part) in does.indexed)
                  TextSpan(
                    text: part,
                    style: i.isOdd
                        ? appTheme(context).textTheme.bodyMedium!
                              .copyWith(
                                fontSize: 15.spMin,
                                fontWeight: Dimension.textSemiBold,
                                color: AppColor.primary,
                              )
                              .inter
                        : null,
                  ),
              ],
            ),
            style: d,
          ),
        ],
      ),
    );
  }
}

/// `.x-clock` + `ClockRow`: the alarm as iPhone's Clock app lists it. 6:30,
/// "Alarm", the switch on.
class _ClockCard extends StatelessWidget {
  const _ClockCard();

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    return ExcludeSemantics(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColor.cardColor,
          borderRadius: BorderRadius.all(Radius.circular(_clockRadius.r)),
        ),
        child: Padding(
          padding: REdgeInsets.fromLTRB(18, 16, 18, 18),
          child: ConstrainedBox(
            // `min-height: 104px` less the padding.
            constraints: const BoxConstraints(minHeight: 104 - 34),
            child: Row(
              spacing: 14.w,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          text: '6:30',
                          children: [
                            WidgetSpan(
                              // Not `baseline`: that needs a dry baseline,
                              // which intrinsic sizing cannot give.
                              alignment: PlaceholderAlignment.aboveBaseline,
                              baseline: TextBaseline.alphabetic,
                              child: SizedBox(width: 4.w),
                            ),
                            TextSpan(
                              text: strings.onboarding_why_am,
                              style: appTheme(context).textTheme.bodyMedium!
                                  .copyWith(
                                    fontSize: 28.spMin,
                                    fontWeight: Dimension.textRegular,
                                  )
                                  .inter,
                            ),
                          ],
                        ),
                        style: appTheme(context).textTheme.bodyMedium!
                            .copyWith(
                              fontSize: 52.spMin,
                              fontWeight: FontWeight.w300,
                              letterSpacing: -1.5,
                              height: 1,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                              color: AppColor.white,
                            )
                            .inter,
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        strings.onboarding_snooze_alarm,
                        style: appTheme(context).textTheme.bodyMedium!
                            .copyWith(
                              fontSize: 16.spMin,
                              fontWeight: Dimension.textRegular,
                              height: 21 / 16,
                              color: AppColor.textGrey,
                            )
                            .inter,
                      ),
                    ],
                  ),
                ),
                const _ClockSwitch(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// `.x-clock-switch`: a switch drawn on (green, knob right). Not a control.
class _ClockSwitch extends StatelessWidget {
  const _ClockSwitch();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 51.w,
      height: 31.h,
      padding: REdgeInsets.all(2),
      alignment: Alignment.centerRight,
      decoration: BoxDecoration(
        color: AppColor.success,
        borderRadius: BorderRadius.all(Radius.circular(16.r)),
      ),
      child: Container(
        width: 27.w,
        height: 27.h,
        decoration: BoxDecoration(
          color: AppColor.white,
          shape: BoxShape.circle,
          boxShadow: [cssShadow(AppColor.clockKnobShadow, y: 2, blur: 4)],
        ),
      ),
    );
  }
}
