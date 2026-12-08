import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/main.dart';
import 'package:eala/features/create_alarm/domain/entities/alarm_draft.dart';
import 'package:eala/features/create_alarm/presentation/widgets/time_wheel.dart';
import 'package:eala/features/create_alarm/presentation/widgets/weekday_picker.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/widgets.dart';

/// Act2.jsx `When` (12): the alarm editor's own wheels and day pills, so
/// the alarm is set exactly the way it will be edited later.
class WhenScreen extends StatelessWidget {
  const WhenScreen({
    required this.onBack,
    required this.onNext,
    required this.wake,
    required this.days,
    required this.onWake,
    required this.onToggleDay,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onNext;
  final AlarmTime wake;

  /// Weekdays chosen, 0 = Sunday; none yet means the default days later.
  final Set<int> days;
  final ValueChanged<AlarmTime> onWake;
  final ValueChanged<int> onToggleDay;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    return OnboardingScreen(
      bloom: const Bloom(),
      children: [
        StepTopBar(progress: 0.73, onBack: onBack, padding: EdgeInsets.zero),
        StepKicker(strings.onboarding_when_kicker, top: 30),
        StepTitle(marked(strings.onboarding_when_title)),
        SizedBox(height: 24.h),
        TimeWheel(
          time: wake,
          hourLabel: strings.create_alarm_hour,
          minuteLabel: strings.create_alarm_minute,
          meridiemLabel: strings.create_alarm_meridiem,
          onChanged: onWake,
        ),
        SizedBox(height: 16.h),
        WeekdayPicker(
          days: days.toList(),
          dayShort: strings.day_short.split(','),
          dayNames: strings.day_names.split(','),
          onToggle: onToggleDay,
        ),
        OnboardingCta(
          children: [
            StepSource(strings.onboarding_when_source, bottom: 12),
            PillButton(
              label: strings.onboarding_when_button,
              enabled: true,
              onPressed: onNext,
            ),
          ],
        ),
      ],
    );
  }
}
