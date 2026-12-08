import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/main.dart';
import 'package:eala/features/onboarding/presentation/widgets/dot_grid.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/widgets.dart';

/// Act1.jsx `Year` (04): a year of snoozing, as hours, days and dots.
class YearScreen extends StatelessWidget {
  const YearScreen({required this.onBack, required this.onNext, super.key});

  final VoidCallback onBack;
  final VoidCallback onNext;

  /// 365 days; the last 7 are the ones snoozed away.
  static const days = 365;
  static const lost = 7;

  @override
  Widget build(BuildContext context) {
    final label = statLabel(context);
    final strings = appLanguage(context);
    return OnboardingScreen(
      bloom: const Bloom(),
      children: [
        StepTopBar(progress: 0.21, onBack: onBack, padding: EdgeInsets.zero),
        StepKicker(strings.onboarding_year_kicker, top: 30),
        StepTitle(marked(strings.onboarding_year_title)),
        SizedBox(height: 26.h),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 10.w,
            children: [
              Expanded(
                child: _Stat(
                  figure: '164',
                  unit: strings.onboarding_year_hours_unit,
                  label: strings.onboarding_year_hours_label,
                ),
              ),
              Expanded(
                child: _Stat(
                  figure: '6.8',
                  unit: strings.onboarding_year_days_unit,
                  label: strings.onboarding_year_days_label,
                  color: AppColor.primary,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 10.h),
        OnboardingCard(
          padding: REdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                image: true,
                label: strings.onboarding_year_grid,
                child: DotGrid(
                  count: days,
                  columns: 25,
                  gap: 5,
                  radius: null,
                  isLit: (i) => i >= days - lost,
                  lit: AppColor.primary,
                  unlit: AppColor.yearDot,
                ),
              ),
              SizedBox(height: 14.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(strings.onboarding_year_dot, style: label),
                  Text(
                    strings.onboarding_year_lost,
                    style: label.copyWith(color: AppColor.primary),
                  ),
                ],
              ),
            ],
          ),
        ),
        OnboardingCta(
          children: [
            StepSource(strings.onboarding_year_source, bottom: 12),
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

/// One of the two figure cards.
class _Stat extends StatelessWidget {
  const _Stat({
    required this.figure,
    required this.unit,
    required this.label,
    this.color,
  });

  final String figure;
  final String unit;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return OnboardingCard(
      padding: REdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(text: figure, children: [statUnit(context, unit, 17)]),
            style: statNum(
              context,
              44,
              letterSpacing: -2,
              color: color ?? AppColor.white,
            ),
          ),
          SizedBox(height: 6.h),
          Text(label, style: statLabel(context)),
        ],
      ),
    );
  }
}
