import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/core/widgets/ghost_button.dart';
import 'package:eala/main.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/widgets.dart';

/// Act1.jsx `Hook` (01): the app icon and the question, then Get started
/// or sign in.
class HookScreen extends StatelessWidget {
  const HookScreen({required this.onStart, required this.onSignIn, super.key});

  final VoidCallback onStart;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    return OnboardingScreen(
      bloom: const Bloom(top: 60, size: 600),
      children: [
        SizedBox(height: 230.h),
        const AppIconTile(size: 72),
        StepTitle(
          marked(strings.onboarding_hook_title),
          top: 18,
          size: 40,
          line: 44 / 40,
          letterSpacing: -1.2,
        ),
        StepSub(strings.onboarding_hook_sub, size: 16),
        OnboardingCta(
          children: [
            PillButton(
              label: strings.onboarding_get_started,
              enabled: true,
              onPressed: onStart,
            ),
            GhostButton(
              label: strings.onboarding_have_account,
              color: AppColor.white,
              onPressed: onSignIn,
            ),
          ],
        ),
      ],
    );
  }
}
