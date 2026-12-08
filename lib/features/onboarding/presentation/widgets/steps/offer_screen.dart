import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/widgets/ghost_button.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/main.dart';

import 'dart:ui' show ImageFilter;

import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/widgets.dart';

const _offerBloomBlur = 16.0;
const _offerBloomTop = -30.0;
const _offerBloomSize = 640.0;
const _offerSheetRadius = 34.0;
const _planRadius = 20.0;

/// Act3.jsx `Offer` (18): the one-time exit offer, a sheet over a blurred
/// bloom. Back and "No thanks" return to the paywall.
class OfferScreen extends StatelessWidget {
  const OfferScreen({required this.onBack, required this.onClaim, super.key});

  final VoidCallback onBack;
  final VoidCallback onClaim;

  @override
  Widget build(BuildContext context) {
    final strings = appLanguage(context);
    return ColoredBox(
      color: AppColor.onPrimary,
      child: Stack(
        children: [
          Positioned.fill(
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(
                sigmaX: _offerBloomBlur,
                sigmaY: _offerBloomBlur,
              ),
              child: const Stack(
                children: [Bloom(top: _offerBloomTop, size: _offerBloomSize)],
              ),
            ),
          ),
          const Positioned.fill(child: ColoredBox(color: AppColor.offerVeil)),
          Align(
            alignment: Alignment.bottomCenter,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColor.offerSheet,
                border: Border(top: BorderSide(color: AppColor.offerSheetEdge)),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(_offerSheetRadius.r),
                ),
              ),
              child: Padding(
                padding: REdgeInsets.fromLTRB(20, 11, 20, 30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 42.h,
                      child: Stack(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: RoundBackButton(onTap: onBack),
                          ),
                          Align(
                            alignment: Alignment.topCenter,
                            child: Padding(
                              padding: REdgeInsets.only(top: 4),
                              child: Container(
                                width: 40.w,
                                height: 5.h,
                                decoration: BoxDecoration(
                                  color: AppColor.grabber,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(3.r),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 14.h),
                    StepKicker(strings.onboarding_offer_kicker, top: 0),
                    StepTitle(marked(strings.onboarding_offer_title)),
                    SizedBox(height: 22.h),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColor.offerCardFill,
                        border: Border.all(color: AppColor.offerCardEdge),
                        borderRadius: BorderRadius.all(
                          Radius.circular(_planRadius.r),
                        ),
                      ),
                      child: Padding(
                        padding: REdgeInsets.all(22),
                        child: Column(
                          children: [
                            Text(
                              strings.onboarding_offer_was,
                              style: statLabel(context).copyWith(
                                decoration: TextDecoration.lineThrough,
                                decorationColor: AppColor.textGrey,
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              strings.onboarding_offer_now,
                              style: statNum(
                                context,
                                64,
                                color: AppColor.white,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              strings.onboarding_offer_per,
                              textAlign: TextAlign.center,
                              style: statLabel(context),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    PillButton(
                      label: strings.onboarding_offer_button,
                      enabled: true,
                      onPressed: onClaim,
                    ),
                    GhostButton(
                      label: strings.onboarding_offer_no,
                      color: AppColor.white,
                      onPressed: onBack,
                    ),
                    StepSource(strings.onboarding_offer_note),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
