import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_color.dart';
import '../../../../core/theme/dimension.dart';
import '../../../../core/widgets/list_group.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../main.dart';
import '../../../alarm/domain/entities/alarm.dart';
import '../../../create_alarm/domain/entities/alarm_draft.dart';
import '../../../create_alarm/domain/entities/alarm_schedule.dart';
import '../../../create_alarm/presentation/widgets/schedule_cards.dart';
import '../../../reasons/domain/entities/reason.dart';
import '../../../reasons/presentation/widgets/reason_emblem.dart';

/// When [alarm] rings next, in the one phrase a card uses: inside a day the countdown
/// ("Next ring · in 8 hr 52 min"), past it the day ("Next ring · Wednesday"); a one-off
/// says so ("Rings Tomorrow · once"), since it has no days to draw. "Off" while it is
/// switched off, and "Won't ring · Alarm access is off" while [blocked].
String alarmRingsLabel(
  Alarm alarm,
  DateTime now,
  AppLocalizations strings, {
  bool blocked = false,
}) {
  if (blocked) return strings.my_alarms_blocked;
  if (!alarm.enabled) return strings.my_alarms_off;
  final next = nextRingOf(alarm, now);
  final until = next.difference(now);
  final String when;
  if (until < const Duration(days: 1)) {
    final minutes = (until.inSeconds / 60).round();
    final h = minutes ~/ 60;
    final m = minutes % 60;
    when = h == 0
        ? strings.my_alarms_in_minutes(m)
        : m == 0
        ? strings.my_alarms_in_hours(h)
        : strings.my_alarms_in_hours_minutes(h, m);
  } else {
    final days = DateTime(
      next.year,
      next.month,
      next.day,
    ).difference(DateTime(now.year, now.month, now.day)).inDays;
    when = days == 1
        ? strings.my_alarms_tomorrow
        : strings.day_names.split(',')[next.weekday % 7];
  }
  return alarm.repeatWeekdays.isEmpty
      ? strings.my_alarms_rings_once(when)
      : strings.my_alarms_next_ring(when);
}

/// One saved alarm on My Alarms, in two sizes: [hero] (the next alarm, under "Next
/// alarm") and a row (every other alarm, under "All alarms").
/// * the goal (its voice's 28 face, greyed while off, and its name) and the on / off
///   switch;
/// * the time it rings next, light and large, with "AM" / "PM";
/// * when that is ([alarmRingsLabel]);
/// * the seven days (S M T W T F S): its days white, the next ring's day ringed in
///   white; a one-off has none.
/// Switched off, the card stays solid and only its contents turn grey (the days too).
/// [blocked] (switched on, but the system has not granted alarm access) promises no
/// ring and marks no day; the switch keeps the person's choice. A tap ([onTap]) opens
/// it in the editor; pressed, the card shrinks to 97 % and goes #1C1C1E. The card is #121212 with a
/// 1 pt #1E1E1E edge. [nameTrailing] follows the name (the onboarding's typing caret).
class AlarmCard extends StatefulWidget {
  const AlarmCard({
    super.key,
    required this.alarm,
    required this.reason,
    required this.now,
    required this.onEnabledChanged,
    required this.onTap,
    this.hero = false,
    this.blocked = false,
    this.nameTrailing,
  });

  final Alarm alarm;

  /// The Reason it plays (null until the cached list has it: then the name it was
  /// saved with is shown).
  final Reason? reason;

  /// The time "next ring" is counted from.
  final DateTime now;
  final ValueChanged<bool> onEnabledChanged;
  final VoidCallback onTap;
  final bool hero;
  final bool blocked;

  /// Drawn right after the goal's name (the onboarding's typing caret).
  final Widget? nameTrailing;

  static const Duration _fade = Duration(milliseconds: 300);

  @override
  State<AlarmCard> createState() => _AlarmCardState();
}

class _AlarmCardState extends State<AlarmCard> {
  bool _down = false;

  void _press(bool down) {
    if (_down != down) setState(() => _down = down);
  }

  @override
  Widget build(BuildContext context) {
    final alarm = widget.alarm;
    final reason = widget.reason;
    final now = widget.now;
    final hero = widget.hero;
    const fade = AlarmCard._fade;
    final strings = appLanguage(context);
    final textTheme = appTheme(context).textTheme;
    final on = alarm.enabled;
    final blocked = on && widget.blocked;
    final next = nextRingOf(alarm, now);
    final time = AlarmTime.fromMinutes(next.hour * 60 + next.minute);
    // The alarm counts days 1 = Mon .. 7 = Sun; the names count 0 = Sun.
    final days = {for (final d in alarm.repeatWeekdays) d % 7};
    final name = reason?.name ?? alarm.label ?? '';
    final meta = alarmRingsLabel(alarm, now, strings, blocked: blocked);
    final ink = on ? AppColor.white : AppColor.textGrey;

    return Semantics(
      container: true,
      button: true,
      label: strings.my_alarms_alarm_semantics(
        time.label,
        repeatLabel(days, repeatWordsOf(strings)),
        name,
        blocked ? strings.my_alarms_blocked_semantics : meta,
      ),
      onTap: widget.onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _press(true),
        onTapUp: (_) => _press(false),
        onTapCancel: () => _press(false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _down ? 0.97 : 1,
          duration: const Duration(milliseconds: 350),
          curve: const Cubic(0.2, 0.9, 0.3, 1.2),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: hero
                ? REdgeInsets.fromLTRB(16, 20, 16, 18)
                : REdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _down ? AppColor.cardColor : AppColor.cardDeep,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: AppColor.cardEdge),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 31.h,
                  child: Row(
                    children: [
                      Expanded(
                        child: ExcludeSemantics(
                          child: Row(
                            children: [
                              if (name.isNotEmpty) ...[
                                ReasonEmblem(
                                  voice: reason?.voice,
                                  name: name,
                                  size: 28,
                                  muted: !on,
                                ),
                                SizedBox(width: 9.w),
                              ],
                              Expanded(
                                child: AnimatedDefaultTextStyle(
                                  duration: fade,
                                  style: textTheme.titleMedium!.copyWith(
                                    fontSize: 15.spMin,
                                    height: 17.5 / 15,
                                    fontWeight: Dimension.textSemiBold,
                                    letterSpacing: -0.2,
                                    color: ink,
                                  ),
                                  child: Text.rich(
                                    TextSpan(
                                      text: name,
                                      children: [
                                        if (widget.nameTrailing
                                            case final trailing?)
                                          WidgetSpan(
                                            alignment: PlaceholderAlignment
                                                .aboveBaseline,
                                            baseline: TextBaseline.alphabetic,
                                            child: Transform.translate(
                                              offset: Offset(0, 3.r),
                                              child: trailing,
                                            ),
                                          ),
                                      ],
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      AppSwitch(
                        value: on,
                        label: strings.my_alarms_switch_semantics(time.label),
                        onChanged: (v) {
                          HapticFeedback.selectionClick();
                          widget.onEnabledChanged(v);
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: hero ? 12.h : 8.h),
                ExcludeSemantics(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      AnimatedDefaultTextStyle(
                        duration: fade,
                        style: textTheme.titleLarge!.copyWith(
                          fontSize: (hero ? 56 : 44).spMin,
                          height: 1,
                          fontWeight: FontWeight.w300,
                          letterSpacing: hero ? -2.2 : -1.6,
                          fontFeatures: const [FontFeature.tabularFigures()],
                          color: ink,
                        ),
                        child: Text(time.clock),
                      ),
                      SizedBox(width: 8.w),
                      AnimatedDefaultTextStyle(
                        duration: fade,
                        style: textTheme.titleLarge!.copyWith(
                          fontSize: (hero ? 20 : 16).spMin,
                          height: 1,
                          fontWeight: Dimension.textSemiBold,
                          letterSpacing: 0,
                          color: ink,
                        ),
                        child: Text(time.meridiem),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: hero ? 8.h : 5.h),
                // A 19.5 line: 2 of air, then the 17.5 text.
                ExcludeSemantics(
                  child: Container(
                    height: 19.5.h,
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      meta,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyLarge!.copyWith(
                        fontSize: 15.spMin,
                        height: 17.5 / 15,
                        letterSpacing: -0.2,
                        color: AppColor.textGrey,
                      ),
                    ),
                  ),
                ),
                if (days.isNotEmpty) ...[
                  SizedBox(height: 13.h),
                  ExcludeSemantics(
                    child: _Days(
                      days: days,
                      small: !hero,
                      off: !on,
                      next: on && !blocked ? next.weekday % 7 : null,
                      letters: strings.day_letters.split(','),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The seven days, reporting rather than asking: a day it rings is white with black
/// letters, the next one to ring wears a 1.5 white ring 2 off it, the rest are #1C1C1E
/// with grey letters. Switched off, its days stay marked in systemGray. 30 (gap 6,
/// letters 13) or [small] 27 (gap 5, 12).
class _Days extends StatelessWidget {
  const _Days({
    required this.days,
    required this.small,
    required this.off,
    required this.next,
    required this.letters,
  });

  /// The CSS `ease` the days change colour with.
  static const Cubic _ease = Cubic(0.25, 0.1, 0.25, 1);

  final Set<int> days;
  final bool small;
  final bool off;
  final int? next;
  final List<String> letters;

  @override
  Widget build(BuildContext context) {
    final size = (small ? 27 : 30).r;
    final style = appTheme(context).textTheme.labelLarge!.copyWith(
      fontSize: (small ? 12 : 13).spMin,
      height: 1.2,
      fontWeight: Dimension.textSemiBold,
      letterSpacing: 0,
    );
    return Row(
      children: [
        for (var d = 0; d < 7; d++) ...[
          if (d > 0) SizedBox(width: (small ? 5 : 6).w),
          CustomPaint(
            foregroundPainter: d == next ? const _NextRing() : null,
            child: AnimatedContainer(
              duration: AlarmCard._fade,
              curve: _ease,
              width: size,
              height: size,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: days.contains(d)
                    ? (off ? AppColor.systemGray : AppColor.white)
                    : AppColor.cardColor,
              ),
              child: AnimatedDefaultTextStyle(
                duration: AlarmCard._fade,
                curve: _ease,
                style: style.copyWith(
                  color: days.contains(d)
                      ? AppColor.onPrimary
                      : (off ? AppColor.textGreyDim : AppColor.textGrey),
                ),
                child: Text(letters[d]),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// A 1.5 white ring, 2 outside the day.
class _NextRing extends CustomPainter {
  const _NextRing();

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = 1.5.r;
    canvas.drawCircle(
      size.center(Offset.zero),
      size.width / 2 + 2.r + stroke / 2,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = AppColor.white,
    );
  }

  @override
  bool shouldRepaint(_NextRing old) => false;
}
