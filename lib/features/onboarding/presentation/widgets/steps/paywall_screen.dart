import 'package:flutter/services.dart';
import 'package:eala/core/widgets/step_top_bar.dart';
import 'package:eala/core/widgets/app_svg_icon.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/gen/assets.gen.dart';
import 'package:eala/main.dart';
import 'package:eala/features/create_alarm/domain/entities/alarm_draft.dart';
import 'package:eala/core/widgets/pressable.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:eala/core/widgets/pill_button.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:eala/features/onboarding/presentation/widgets/negative_margin.dart';
import 'package:flutter/widgets.dart';

const _screenSide = 20.0;
const _screenTop = 54.0;
const _ghostHeight = 44.0;
const _paywallIconRadius = 14.0;
const _paywallIcon = 60.0;
const _planSheetRadius = 28.0;
const _restoreOpacity = 0.55;
const _featureOrb = 40.0;
const _planEdge = 2.0;
const _planRadius = 20.0;
const _planTick = 22.0;

/// Act3.jsx `Paywall` (17): their alarm is ready, keep it? What Premium
/// gives, then Monthly or Annual (preselected, with the free days) on a
/// sheet at the foot. Back opens the exit offer once.
class PaywallScreen extends StatefulWidget {
  const PaywallScreen({
    required this.onBack,
    required this.onSubscribe,
    required this.onRestore,
    required this.wake,
    required this.voices,
    required this.tones,
    super.key,
  });

  /// Names the alarm in the title.
  final AlarmTime wake;

  /// How many voices and tones the server has (the second feature).
  final int voices;
  final int tones;
  final VoidCallback onBack;

  /// With the plan's id: `annual` or `monthly`.
  final ValueChanged<String> onSubscribe;
  final VoidCallback onRestore;

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

/// `FEATURES`' 20-viewBox glyphs (1.7 strokes), in order; their words are
/// in the arb.
final _features = <SvgGenImage>[
  Assets.icons.onboarding.sunrise,
  Assets.icons.onboarding.voiceBars,
  Assets.icons.settings.bell,
  Assets.icons.alarm,
  Assets.icons.onboarding.chat,
  Assets.icons.page.plus,
  Assets.icons.onboarding.book,
];

class _PaywallScreenState extends State<PaywallScreen> {
  String _plan = 'annual';

  void _pick(String plan) {
    HapticFeedback.lightImpact().ignore();
    setState(() => _plan = plan);
  }

  @override
  Widget build(BuildContext context) {
    final annual = _plan == 'annual';
    final strings = appLanguage(context);
    final features = [
      (strings.onboarding_paywall_f1, strings.onboarding_paywall_f1_note),
      (
        strings.onboarding_paywall_f2(widget.voices, widget.tones),
        strings.onboarding_paywall_f2_note,
      ),
      (strings.onboarding_paywall_f3, strings.onboarding_paywall_f3_note),
      (strings.onboarding_paywall_f4, strings.onboarding_paywall_f4_note),
      (strings.onboarding_paywall_f5, strings.onboarding_paywall_f5_note),
      (strings.onboarding_paywall_f7, strings.onboarding_paywall_f7_note),
      (strings.onboarding_paywall_f6, strings.onboarding_paywall_f6_note),
    ];
    return ColoredBox(
      color: AppColor.onPrimary,
      child: Stack(
        children: [
          const Bloom(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Padding(
                  padding: REdgeInsets.fromLTRB(
                    _screenSide,
                    _screenTop,
                    _screenSide,
                    0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: _ghostHeight.h,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            RoundBackButton(onTap: widget.onBack),
                            _Restore(onTap: widget.onRestore),
                          ],
                        ),
                      ),
                      NegativeMargin(
                        top: 10.h,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Center(
                              child: Semantics(
                                image: true,
                                label: strings.onboarding_notify_app,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(_paywallIconRadius.r),
                                  ),
                                  child: Assets.brand.appIcon.image(
                                    width: _paywallIcon,
                                    height: _paywallIcon,
                                    excludeFromSemantics: true,
                                  ),
                                ),
                              ),
                            ),
                            StepTitle(
                              marked(
                                strings.onboarding_paywall_title(
                                  '${widget.wake.clock}\u00a0'
                                  '${widget.wake.meridiem}',
                                ),
                              ),
                              top: 14,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 22.h),
                      Expanded(
                        child: SingleChildScrollView(
                          physics: const ClampingScrollPhysics(),
                          padding: REdgeInsets.only(bottom: 18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            spacing: 18.h,
                            children: [
                              for (final (i, glyph) in _features.indexed)
                                _Feature(
                                  title: features[i].$1,
                                  line: features[i].$2,
                                  glyph: glyph,
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColor.cardDeep,
                  border: Border(top: BorderSide(color: AppColor.cardEdge)),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(_planSheetRadius.r),
                  ),
                ),
                child: Padding(
                  padding: REdgeInsets.fromLTRB(18, 23, 18, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: 10.w,
                          children: [
                            Expanded(
                              child: _PlanCard(
                                title: strings.onboarding_paywall_monthly,
                                price: strings.onboarding_paywall_monthly_price,
                                on: !annual,
                                onTap: () => _pick('monthly'),
                              ),
                            ),
                            Expanded(
                              child: _PlanCard(
                                title: strings.onboarding_paywall_annual,
                                price: strings.onboarding_paywall_annual_price,
                                badge: strings.onboarding_paywall_free_days,
                                on: annual,
                                onTap: () => _pick('annual'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 12.h),
                      PillButton(
                        label: annual
                            ? strings.onboarding_paywall_start_trial
                            : strings.onboarding_paywall_subscribe_monthly,
                        enabled: true,
                        onPressed: () => widget.onSubscribe(_plan),
                      ),
                      StepSub(
                        annual
                            ? strings.onboarding_paywall_note_annual
                            : strings.onboarding_paywall_note_monthly,
                        top: 14,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Restore: a quiet text button, white at 55 %.
class _Restore extends StatelessWidget {
  const _Restore({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Pressable(
    onTap: onTap,
    semanticLabel: appLanguage(context).onboarding_paywall_restore,
    pressedScale: AppMotion.pressScale,
    duration: AppMotion.press,
    curve: AppMotion.pressCurve,
    child: Padding(
      padding: REdgeInsets.symmetric(horizontal: 2),
      child: SizedBox(
        height: _ghostHeight.h,
        child: Center(
          child: Opacity(
            opacity: _restoreOpacity,
            child: ExcludeSemantics(
              child: Text(
                appLanguage(context).onboarding_paywall_restore,
                style: appTheme(context).textTheme.bodyMedium!
                    .copyWith(
                      fontSize: 15.spMin,
                      fontWeight: Dimension.textMedium,
                      color: AppColor.white,
                    )
                    .inter,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/// One thing Premium gives: an orb with its glyph, a title and a line.
class _Feature extends StatelessWidget {
  const _Feature({
    required this.title,
    required this.line,
    required this.glyph,
  });

  final String title;
  final String line;
  final SvgGenImage glyph;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 14.w,
      children: [
        Container(
          width: _featureOrb.w,
          height: _featureOrb.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColor.progressTrack,
            shape: BoxShape.circle,
          ),
          child: AppSvgIcon(glyph, size: 18.r, color: AppColor.white),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2.h,
            children: [
              Text(
                title,
                style: appTheme(context).textTheme.bodyMedium!
                    .copyWith(
                      fontSize: 16.spMin,
                      fontWeight: Dimension.textSemiBold,
                      color: AppColor.white,
                    )
                    .inter,
              ),
              Text(
                line,
                style: appTheme(context).textTheme.bodyMedium!
                    .copyWith(
                      fontSize: 15.spMin,
                      fontWeight: Dimension.textRegular,
                      height: 19 / 15,
                      color: AppColor.textGrey,
                    )
                    .inter,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// `.x-plan`: a plan card, white with a tick once chosen; Annual wears the
/// free days on its top edge.
class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.title,
    required this.price,
    required this.on,
    required this.onTap,
    this.badge,
  });

  final String title;
  final String price;
  final bool on;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.resolve(context, AppMotion.colorChange);
    final ink = on ? AppColor.onPrimary : AppColor.white;
    final badge = this.badge;
    return Pressable(
      onTap: onTap,
      semanticLabel: '$title, $price',
      pressedScale: AppMotion.pressScale,
      duration: AppMotion.press,
      curve: AppMotion.pressCurve,
      child: Semantics(
        selected: on,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            AnimatedContainer(
              width: double.infinity,
              duration: duration,
              curve: AppMotion.cssEase,
              padding: REdgeInsets.fromLTRB(10, 20, 10, 14),
              decoration: BoxDecoration(
                color: on ? AppColor.white : AppColor.cardDeep,
                border: Border.all(
                  color: on ? AppColor.white : AppColor.cardEdge,
                  width: _planEdge.r,
                ),
                borderRadius: BorderRadius.all(Radius.circular(_planRadius.r)),
              ),
              child: ExcludeSemantics(
                child: AnimatedDefaultTextStyle(
                  duration: duration,
                  curve: AppMotion.cssEase,
                  style: appTheme(context).textTheme.bodyMedium!
                      .copyWith(
                        fontSize: 17.spMin,
                        fontWeight: Dimension.textSemiBold,
                        color: ink,
                      )
                      .inter,
                  child: Column(
                    spacing: 6.h,
                    children: [
                      Text(title, textAlign: TextAlign.center),
                      Text(
                        price,
                        textAlign: TextAlign.center,
                        style: appTheme(context).textTheme.bodyMedium!
                            .copyWith(
                              fontSize: 20.spMin,
                              fontWeight: Dimension.textRegular,
                              color: ink,
                            )
                            .inter,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (on)
              Positioned(
                top: (_planEdge + 10).h,
                right: (_planEdge + 10).w,
                child: Container(
                  width: _planTick.w,
                  height: _planTick.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColor.primary,
                    shape: BoxShape.circle,
                  ),
                  child: AppSvgIcon(
                    Assets.icons.check,
                    size: 11.r,
                    color: AppColor.onPrimary,
                  ),
                ),
              ),
            if (badge != null)
              Positioned(
                top: -11.h,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: REdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColor.primary,
                      borderRadius: BorderRadius.all(Radius.circular(10.r)),
                    ),
                    child: ExcludeSemantics(
                      child: Text(
                        badge,
                        style: appTheme(context).textTheme.bodyMedium!
                            .copyWith(
                              fontSize: 12.spMin,
                              fontWeight: Dimension.textSemiBold,
                              color: AppColor.onPrimary,
                            )
                            .inter,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
