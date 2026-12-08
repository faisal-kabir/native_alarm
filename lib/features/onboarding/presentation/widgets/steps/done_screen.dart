import 'package:eala/core/widgets/ghost_button.dart';
import 'package:eala/gen/assets.gen.dart';
import 'package:eala/core/widgets/app_svg_icon.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/main.dart';
import 'package:eala/features/create_alarm/domain/entities/alarm_draft.dart';
import 'package:eala/features/auth/domain/entities/auth_provider.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/widgets.dart';

const _doneBadge = 60.0;

/// Act3.jsx `Done` (19): see you at the alarm. Signing in keeps it safe;
/// every answer leaves onboarding.
class DoneScreen extends StatelessWidget {
  const DoneScreen({
    required this.wake,
    required this.name,
    required this.onProvider,
    required this.onSkip,
    super.key,
  });

  final AlarmTime wake;

  /// Already trimmed; empty when they gave none.
  final String name;
  final ValueChanged<AuthProvider> onProvider;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    final time = wake.label;
    return OnboardingScreen(
      bloom: const Bloom(top: 0),
      children: [
        SizedBox(height: 110.h),
        Center(
          child: Container(
            width: _doneBadge.w,
            height: _doneBadge.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColor.primary,
              shape: BoxShape.circle,
            ),
            child: AppSvgIcon(
              Assets.icons.check,
              size: 24.r,
              color: AppColor.onPrimary,
            ),
          ),
        ),
        StepKicker(strings.onboarding_done_kicker),
        StepTitle(
          marked(
            name.isEmpty
                ? strings.onboarding_done_title(time)
                : strings.onboarding_done_title_named(time, name),
          ),
          size: 36,
          line: 40 / 36,
        ),
        StepSub(strings.onboarding_done_sub),
        OnboardingCta(
          children: [
            Padding(
              padding: REdgeInsets.only(bottom: 12),
              child: Text(
                strings.onboarding_done_keep,
                textAlign: TextAlign.center,
                style: appTheme(context).textTheme.bodyMedium!
                    .copyWith(
                      fontSize: 15.spMin,
                      fontWeight: Dimension.textRegular,
                      height: 21 / 15,
                      color: AppColor.white,
                    )
                    .inter,
              ),
            ),
            PillButton(
              label: strings.onboarding_sign_in_apple,
              enabled: true,
              light: true,
              leading: AppSvgIcon(
                Assets.icons.auth.apple,
                size: 18.r,
                color: AppColor.onPrimary,
              ),
              onPressed: () => onProvider(AuthProvider.apple),
            ),
            Padding(
              padding: REdgeInsets.only(top: 8),
              child: PillButton(
                label: strings.onboarding_sign_in_google,
                enabled: true,
                quiet: true,
                disabledColor: AppColor.cardColor,
                leading: Assets.icons.auth.google.svg(
                  width: 17.r,
                  height: 17.r,
                  excludeFromSemantics: true,
                ),
                onPressed: () => onProvider(AuthProvider.google),
              ),
            ),
            GhostButton(
              label: strings.common_skip_for_now,
              color: AppColor.white,
              onPressed: onSkip,
            ),
          ],
        ),
      ],
    );
  }
}
