import 'package:eala/core/widgets/ghost_button.dart';
import 'package:flutter/services.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/gen/assets.gen.dart';
import 'package:eala/main.dart';

import 'dart:async';

import 'package:eala/features/onboarding/presentation/widgets/act3_badges.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/widgets.dart';

const _noticeRadius = 22.0;
const _noticeIconRadius = 9.0;
const _noticeIcon = 38.0;

/// Act3.jsx `Notify` (16): a promise to warn before the trial charges, with
/// the notification it will be. The button opens the system's question;
/// either answer moves on. "Not now" skips the question, to ask later.
class NotifyScreen extends StatefulWidget {
  const NotifyScreen({
    required this.onAllow,
    required this.onSkip,
    required this.ask,
    super.key,
  });

  final VoidCallback onAllow;

  /// The system's own prompt, answering whether it was allowed.
  final Future<bool> Function() ask;
  final VoidCallback onSkip;

  @override
  State<NotifyScreen> createState() => _NotifyScreenState();
}

class _NotifyScreenState extends State<NotifyScreen> {
  Future<void> _askSystem(Future<bool> Function() ask) async {
    final allowed = await ask();
    if (!mounted) return;
    allowed ? widget.onAllow() : widget.onSkip();
  }

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    return OnboardingScreen(
      bloom: const Bloom(tone: BloomTone.dusk),
      children: [
        StepTopBar(progress: 0.93, padding: EdgeInsets.zero),
        SizedBox(height: 60.h),
        const Act3BadgeView(Act3Badge.shield),
        StepKicker(strings.onboarding_notify_kicker),
        StepTitle(marked(strings.onboarding_notify_title)),
        StepSub(strings.onboarding_notify_sub),
        SizedBox(height: 30.h),
        OnboardingCard(
          radius: _noticeRadius,
          padding: REdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12.w,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.all(
                  Radius.circular(_noticeIconRadius.r),
                ),
                child: Assets.brand.appIcon.image(
                  width: _noticeIcon,
                  height: _noticeIcon,
                  excludeFromSemantics: true,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 2.h,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          strings.onboarding_notify_app,
                          style: appTheme(context).textTheme.bodyMedium!
                              .copyWith(
                                fontSize: 15.spMin,
                                fontWeight: Dimension.textSemiBold,
                                color: AppColor.white,
                              )
                              .inter,
                        ),
                        Text(
                          strings.onboarding_notify_day,
                          style: statLabel(context),
                        ),
                      ],
                    ),
                    Text(
                      strings.onboarding_notify_text,
                      style: appTheme(context).textTheme.bodyMedium!
                          .copyWith(
                            fontSize: 15.spMin,
                            fontWeight: Dimension.textRegular,
                            height: 19 / 15,
                            color: AppColor.noticeText,
                          )
                          .inter,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        OnboardingCta(
          children: [
            PillButton(
              label: strings.onboarding_notify_button,
              enabled: true,
              onPressed: () {
                HapticFeedback.lightImpact().ignore();
                unawaited(_askSystem(widget.ask));
              },
            ),
            GhostButton(
              label: strings.common_not_now,
              color: AppColor.white,
              onPressed: widget.onSkip,
            ),
          ],
        ),
      ],
    );
  }
}
