import 'package:flutter/services.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/gen/assets.gen.dart';
import 'package:eala/core/widgets/app_svg_icon.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/main.dart';
import 'package:eala/features/onboarding/domain/entities/onboarding_answers.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:eala/features/onboarding/presentation/widgets/pick_row.dart';
import 'package:flutter/widgets.dart';

/// Act1.jsx `Mirror` (02): "How do your mornings usually go?", one answer.
class MirrorScreen extends StatelessWidget {
  const MirrorScreen({
    required this.onBack,
    required this.onNext,
    required this.value,
    required this.onChange,
    super.key,
  });

  final VoidCallback onBack;
  final VoidCallback onNext;

  /// The answer, kept as a one-item list as the prototype keeps it.
  final List<MorningAnswer> value;
  final ValueChanged<List<MorningAnswer>> onChange;

  static final List<(MorningAnswer, SvgGenImage)> _rows = [
    (MorningAnswer.snooze, Assets.icons.onboarding.snooze),
    (MorningAnswer.racing, Assets.icons.onboarding.cloud),
    (MorningAnswer.phone, Assets.icons.onboarding.chart),
    (MorningAnswer.drive, Assets.icons.onboarding.bolt),
  ];

  void _pick(MorningAnswer id) {
    HapticFeedback.lightImpact().ignore();
    onChange([id]);
  }

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    String label(MorningAnswer id) => switch (id) {
      MorningAnswer.snooze => strings.onboarding_mirror_snooze,
      MorningAnswer.racing => strings.onboarding_mirror_racing,
      MorningAnswer.phone => strings.onboarding_mirror_phone,
      MorningAnswer.drive => strings.onboarding_mirror_drive,
    };
    return OnboardingScreen(
      bloom: const Bloom(tone: BloomTone.cool),
      children: [
        StepTopBar(progress: 0.07, onBack: onBack, padding: EdgeInsets.zero),
        SizedBox(height: 34.h),
        StepBadge(
          child: AppSvgIcon(
            Assets.icons.onboarding.moon,
            size: 22.r,
            color: AppColor.onPrimary,
          ),
        ),
        StepKicker(strings.onboarding_mirror_kicker),
        StepTitle(marked(strings.onboarding_mirror_title)),
        SizedBox(height: 26.h),
        for (final (i, (id, glyph)) in _rows.indexed) ...[
          if (i > 0) SizedBox(height: 10.h),
          PickRow(
            ground: PickGround.screen,
            role: PickRole.toggle,
            lead: PickGlyphOrb(icon: glyph, on: value.contains(id)),
            name: label(id),
            on: value.contains(id),
            onTap: () => _pick(id),
          ),
        ],
        OnboardingCta(
          children: [
            PillButton(
              label: strings.common_continue,
              enabled: value.isNotEmpty,
              onPressed: onNext,
            ),
          ],
        ),
      ],
    );
  }
}
