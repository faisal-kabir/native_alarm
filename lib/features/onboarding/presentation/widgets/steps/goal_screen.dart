import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/main.dart';
import 'package:eala/features/onboarding/presentation/widgets/act2_badges.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/answer_chip.dart';
import 'package:eala/features/onboarding/presentation/widgets/fading_list.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/widgets.dart';

const _chipGap = 8.0;

/// Act2.jsx `Goal` (08): which of ten areas the goal is about. One.
class GoalScreen extends StatelessWidget {
  const GoalScreen({
    required this.onBack,
    required this.onNext,
    required this.areas,
    required this.value,
    required this.onChange,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onNext;

  /// The area chosen, one of [areas]; null before one is.
  /// The server's areas of life (`goal_topic` labels).
  final List<String> areas;
  final String? value;
  final ValueChanged<String> onChange;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    // The server has many areas: they scroll under the top bar, and
    // Continue stays pinned at the foot, reachable after a pick.
    return OnboardingScreen(
      scrolls: false,
      bloom: const Bloom(),
      children: [
        StepTopBar(progress: 0.47, onBack: onBack, padding: EdgeInsets.zero),
        Expanded(
          child: FadingList(
            label: marked(strings.onboarding_goal_title).join(),
            gap: 0,
            children: [
              SizedBox(height: 34.h),
              const Act2BadgeView(Act2Badge.target),
              StepKicker(strings.onboarding_kicker_building),
              StepTitle(marked(strings.onboarding_goal_title)),
              StepSub(strings.onboarding_goal_sub),
              SizedBox(height: 26.h),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: _chipGap.w,
                runSpacing: _chipGap.h,
                children: [
                  for (final a in areas)
                    AnswerChip(a, on: value == a, onTap: () => onChange(a)),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 10.h),
        PillButton(
          label: strings.common_continue,
          enabled: value != null,
          onPressed: onNext,
        ),
      ],
    );
  }
}
