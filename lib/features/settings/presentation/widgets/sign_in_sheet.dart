import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_color.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/app_svg_icon.dart';
import '../../../../core/widgets/pill_button.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../main.dart';
import '../../../auth/domain/entities/auth_provider.dart';

/// The sign-in sheet: "Keep your goals safe", one line, and the two providers' buttons.
/// Returns the provider the person tapped, null when they closed it (the ✕, a swipe down
/// or the scrim are the way out: nothing here insists).
Future<AuthProvider?> showSignInSheet(BuildContext context) =>
    showAppSheet<AuthProvider>(context, builder: (_) => const _SignInSheet());

class _SignInSheet extends StatelessWidget {
  const _SignInSheet();

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    return AppSheet(
      title: strings.account_sign_in_title,
      subtitle: strings.account_sign_in_subtitle,
      body: Padding(
        padding: REdgeInsets.fromLTRB(20, 4, 20, 14),
        child: SignInButtons(onChosen: AppSheetScope.of(context).close),
      ),
    );
  }
}

/// The one Apple / Google pair of the app (the sign-in sheet's and Profile's). Apple's
/// button goes where Apple sign-in works: on an iPhone (Android has no Apple sheet;
/// Google is enough there). While [enabled] is false (a sign-in on its way) the pair
/// is dimmed and does not answer.
class SignInButtons extends StatelessWidget {
  const SignInButtons({super.key, required this.onChosen, this.enabled = true});

  final ValueChanged<AuthProvider> onChosen;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    return IgnorePointer(
      ignoring: !enabled,
      child: AnimatedOpacity(
        opacity: enabled ? 1 : 0.5,
        duration: const Duration(milliseconds: 180),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (defaultTargetPlatform != TargetPlatform.android) ...[
              PillButton(
                label: strings.account_sign_in_apple,
                enabled: true,
                light: true,
                leading: AppSvgIcon(
                  Assets.icons.auth.apple,
                  size: 19.r,
                  color: AppColor.onPrimary,
                ),
                onPressed: () => onChosen(AuthProvider.apple),
              ),
              SizedBox(height: 10.h),
            ],
            PillButton(
              label: strings.account_sign_in_google,
              enabled: true,
              quiet: true,
              leading: Assets.icons.auth.google.svg(
                width: 18.r,
                height: 18.r,
                excludeFromSemantics: true,
              ),
              onPressed: () => onChosen(AuthProvider.google),
            ),
          ],
        ),
      ),
    );
  }
}
