import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/main.dart';
import 'package:eala/features/onboarding/presentation/widgets/dot_grid.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/widgets.dart';

/// Act1.jsx `NotAlone` (05, "You're normal"): 56 of 100 alarm mornings
/// start with snooze.
class NotAloneScreen extends StatelessWidget {
  const NotAloneScreen({required this.onBack, required this.onNext, super.key});

  final VoidCallback onBack;
  final VoidCallback onNext;

  static const snoozed = 56;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    return OnboardingScreen(
      bottom: 44,
      bloom: const Bloom(tone: BloomTone.dusk),
      children: [
        StepTopBar(progress: 0.29, onBack: onBack, padding: EdgeInsets.zero),
        StepKicker(strings.onboarding_normal_kicker, top: 30),
        StepTitle(marked(strings.onboarding_normal_title)),
        SizedBox(height: 22.h),
        OnboardingCard(
          padding: REdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text.rich(
                    TextSpan(
                      text: '$snoozed',
                      children: [statUnit(context, '%', 32)],
                    ),
                    style: statNum(
                      context,
                      68,
                      letterSpacing: -4,
                      color: AppColor.white,
                    ),
                  ),
                  Padding(
                    padding: REdgeInsets.only(bottom: 8),
                    child: Text(
                      strings.onboarding_normal_label,
                      textAlign: TextAlign.right,
                      style: appTheme(context).textTheme.bodyMedium!
                          .copyWith(
                            fontSize: 15.spMin,
                            fontWeight: Dimension.textRegular,
                            height: 19 / 15,
                            color: AppColor.textGrey,
                          )
                          .inter,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: REdgeInsets.fromLTRB(22, 14, 22, 0),
                child: Semantics(
                  image: true,
                  label: strings.onboarding_normal_grid,
                  child: DotGrid(
                    count: 100,
                    columns: 10,
                    gap: 5,
                    radius: 5,
                    isLit: (i) => i < snoozed,
                    lit: AppColor.primary,
                    unlit: AppColor.appIconRim,
                  ),
                ),
              ),
            ],
          ),
        ),
        StepSource(strings.onboarding_normal_source, top: 14),
        OnboardingCta(
          children: [
            StepSub(
              strings.onboarding_normal_sub,
              top: 0,
              bottom: 14,
              color: AppColor.white,
            ),
            PillButton(
              label: strings.common_continue,
              enabled: true,
              onPressed: onNext,
            ),
          ],
        ),
      ],
    );
  }
}
