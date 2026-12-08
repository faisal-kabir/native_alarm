import 'package:eala/core/widgets/ghost_button.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/gen/assets.gen.dart';
import 'package:eala/core/widgets/app_svg_icon.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/main.dart';
import 'package:eala/features/auth/domain/entities/auth_provider.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/material.dart';

/// Act1.jsx `SignIn` (01b): Apple, Google, or an emailed link; or back to
/// the start as someone new.
class SignInScreen extends StatefulWidget {
  const SignInScreen({
    required this.onBack,
    required this.onProvider,
    required this.onEmail,
    required this.onNew,
    super.key,
  });

  final VoidCallback onBack;
  final ValueChanged<AuthProvider> onProvider;
  final ValueChanged<String> onEmail;
  final VoidCallback onNew;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final input = appTheme(context).textTheme.bodyMedium!
        .copyWith(fontSize: 17.spMin, fontWeight: Dimension.textMedium)
        .inter;
    final strings = appLanguage(context);
    return OnboardingScreen(
      bloom: const Bloom(),
      children: [
        StepTopBar(
          progress: null,
          onBack: widget.onBack,
          padding: EdgeInsets.zero,
        ),
        SizedBox(height: 40.h),
        const AppIconTile(size: 64),
        StepKicker(strings.onboarding_sign_in_kicker),
        StepTitle(marked(strings.onboarding_sign_in_title)),
        StepSub(strings.onboarding_sign_in_sub),
        SizedBox(height: 32.h),
        PillButton(
          label: strings.onboarding_sign_in_apple,
          enabled: true,
          light: true,
          leading: AppSvgIcon(
            Assets.icons.auth.apple,
            size: 18.r,
            color: AppColor.onPrimary,
          ),
          onPressed: () => widget.onProvider(AuthProvider.apple),
        ),
        SizedBox(height: 10.h),
        PillButton(
          label: strings.onboarding_sign_in_google,
          enabled: true,
          quiet: true,
          disabledColor: AppColor.cardColor,
          leading: Assets.icons.auth.google.svg(
            width: 17.r,
            height: 17.r,
            excludeFromSemantics: true,
          ),
          onPressed: () => widget.onProvider(AuthProvider.google),
        ),
        const _Or(),
        OnboardingCard(
          padding: REdgeInsets.symmetric(vertical: 14, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // An inline label: its line box is the card's 16 pt strut.
              ExcludeSemantics(
                child: Text(
                  strings.onboarding_sign_in_email,
                  style: statLabel(context),
                  strutStyle: StrutStyle.fromTextStyle(
                    appTheme(context).textTheme.bodyMedium!
                        .copyWith(
                          fontSize: 16.spMin,
                          fontWeight: Dimension.textRegular,
                        )
                        .inter,
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              Semantics(
                label: strings.onboarding_sign_in_email,
                child: TextField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  autocorrect: false,
                  textInputAction: TextInputAction.done,
                  style: input.copyWith(color: AppColor.white),
                  cursorColor: AppColor.primary,
                  keyboardAppearance: Brightness.dark,
                  decoration: InputDecoration.collapsed(
                    hintText: strings.onboarding_sign_in_email_hint,
                    hintStyle: input.copyWith(color: AppColor.textGreyDim),
                  ),
                ),
              ),
            ],
          ),
        ),
        OnboardingCta(
          children: [
            PillButton(
              label: strings.onboarding_sign_in_email_button,
              enabled: true,
              onPressed: () => widget.onEmail(_email.text),
            ),
            GhostButton(
              label: strings.onboarding_sign_in_new,
              color: AppColor.white,
              onPressed: widget.onNew,
            ),
          ],
        ),
      ],
    );
  }
}

/// The "or" between the providers and the email card: two hairlines.
class _Or extends StatelessWidget {
  const _Or();

  @override
  Widget build(BuildContext context) {
    final line = Expanded(
      child: SizedBox(
        height: 1.h,
        child: ColoredBox(color: AppColor.cardEdge),
      ),
    );
    return ExcludeSemantics(
      child: Padding(
        padding: REdgeInsets.symmetric(vertical: 22),
        child: Row(
          spacing: 12.w,
          children: [
            line,
            Text(
              appLanguage(context).onboarding_sign_in_or,
              style: statLabel(context),
            ),
            line,
          ],
        ),
      ),
    );
  }
}
