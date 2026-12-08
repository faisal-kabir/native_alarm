import 'package:eala/core/widgets/check_circle.dart';
import 'package:eala/gen/assets.gen.dart';
import 'package:eala/core/widgets/app_svg_icon.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/main.dart';
import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/core/widgets/pressable.dart';
import 'package:flutter/widgets.dart';

const _listRowPadding = 12.0;

/// How a [PickRow] is announced.
enum PickRole {
  /// One choice in a group (`role="radio"`, `aria-checked`).
  radio,

  /// A toggle button (`aria-pressed`).
  toggle,

  /// A plain button ("New goal").
  button,
}

/// How a [PickRow] lays its two lines out.
enum PickLines {
  /// `FreshPick`: two blocks; the second is one line, cut with an ellipsis.
  block,

  /// `VoiceRow`/`TrackRow`: the second line sits in a line box of the
  /// first's size, so the pair stands 2.5 pt taller.
  inline,
}

/// Where a [PickRow] stands.
enum PickGround {
  /// In a sheet (`FreshPick`): a grey card, 68 tall, 12 pt gaps.
  sheet,

  /// On an onboarding screen (`.x-card.x-row` on black): a near-black card
  /// with a 1 pt edge, 64 tall, padded 16, 14 pt gaps.
  screen,

  /// A voice or soundtrack on an onboarding screen: [screen]'s card, 68
  /// tall, padded 12, 12 pt gaps.
  list,
}

/// fresh.css `.x-card.x-row` inside a sheet (`FreshPick` in sheets.jsx):
/// a grey card row, white when chosen, with a leading picture, a name and a
/// line, and a check (or a ▶) at the end.
class PickRow extends StatelessWidget {
  const PickRow({
    required this.lead,
    required this.name,
    required this.on,
    required this.onTap,
    super.key,
    this.desc,
    this.trail,
    this.lines = PickLines.block,
    this.semanticLabel,
    this.role = PickRole.radio,
    this.check = true,
    this.ground = PickGround.sheet,
  });

  final Widget lead;
  final String name;
  final String? desc;
  final bool on;
  final VoidCallback onTap;

  /// Replaces the check.
  final Widget? trail;
  final PickLines lines;

  /// Read instead of the name and line.
  final String? semanticLabel;

  final PickRole role;

  /// Ends in a check when there is no [trail]; false ends on the words.
  final bool check;

  final PickGround ground;

  /// `min-height: 68px` in a sheet.
  static const height = 68.0;

  /// `min-height: 64px` on a screen.
  static const screenHeight = 64.0;

  @override
  Widget build(BuildContext context) {
    final onScreen = ground != PickGround.sheet;
    final roomy = ground == PickGround.screen;
    final duration = AppMotion.resolve(context, AppMotion.colorChange);
    final descStyle = appTheme(context).textTheme.bodyMedium!
        .copyWith(
          fontSize: 15.spMin,
          fontWeight: Dimension.textRegular,
          color: on ? AppColor.onSelected2 : AppColor.textGrey,
        )
        .inter;
    final second = desc == null
        ? null
        : lines == PickLines.block
        ? Text(
            desc!,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: descStyle,
          )
        : Text(
            desc!,
            style: descStyle,
            strutStyle: StrutStyle.fromTextStyle(
              appTheme(context).textTheme.bodyMedium!
                  .copyWith(
                    fontSize: 17.spMin,
                    fontWeight: Dimension.textSemiBold,
                    letterSpacing: -0.2,
                  )
                  .inter,
            ),
          );
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedDefaultTextStyle(
          duration: duration,
          curve: AppMotion.cssEase,
          style: appTheme(context).textTheme.bodyMedium!
              .copyWith(
                fontSize: 17.spMin,
                fontWeight: Dimension.textSemiBold,
                letterSpacing: -0.2,
                color: on ? AppColor.onPrimary : AppColor.white,
              )
              .inter,
          child: Text(name),
        ),
        ?second,
      ],
    );
    return Semantics(
      container: true,
      inMutuallyExclusiveGroup: role == PickRole.radio,
      checked: role == PickRole.radio ? on : null,
      toggled: role == PickRole.toggle ? on : null,
      label: semanticLabel,
      child: Pressable(
        onTap: onTap,
        isButton: role != PickRole.radio,
        pressedScale: AppMotion.pressScale,
        duration: AppMotion.press,
        curve: AppMotion.pressCurve,
        child: AnimatedContainer(
          duration: duration,
          curve: AppMotion.cssEase,
          constraints: BoxConstraints(minHeight: roomy ? screenHeight : height),
          // 12 pt plus the sheet card's transparent 1 pt border; on a
          // screen, 16 pt inside the drawn border (which the box insets).
          padding: switch (ground) {
            PickGround.screen => REdgeInsets.symmetric(horizontal: 16),
            // 12 all round: a one-line row stays 68 (44 + 24), a two-line
            // description no longer touches the edges.
            PickGround.list => REdgeInsets.all(_listRowPadding),
            // 10 above and below: a one-line row stays 68, a wrapped
            // description does not touch the edges.
            PickGround.sheet => REdgeInsets.symmetric(
              horizontal: 13,
              vertical: 10,
            ),
          },
          decoration: BoxDecoration(
            color: on
                ? AppColor.white
                : (onScreen ? AppColor.cardDeep : AppColor.surfaceSecondary),
            border: onScreen
                ? Border.all(color: on ? AppColor.white : AppColor.cardEdge)
                : null,
            borderRadius: BorderRadius.all(Radius.circular(20.r)),
          ),
          child: Row(
            spacing: roomy ? 14 : 12,
            children: [
              lead,
              Expanded(
                child: ExcludeSemantics(
                  excluding: semanticLabel != null,
                  child: text,
                ),
              ),
              ?trail ??
                  (check
                      ? CheckCircle(
                          on: on,
                          size: 24,
                          iconSize: 12,
                          color: AppColor.onPrimary,
                          checkColor: AppColor.white,
                          ringColor: AppColor.pickRing,
                        )
                      : null),
            ],
          ),
        ),
      ),
    );
  }
}

/// fresh.css `.x-orb` as the goal picker's "New goal" row leads with it:
/// an accent plus on a soft accent disc.
class PickOrb extends StatelessWidget {
  const PickOrb({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44.w,
      height: 44.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColor.accentSoft,
        shape: BoxShape.circle,
      ),
      child: AppSvgIcon(
        Assets.icons.page.plus,
        size: 24.r,
        color: AppColor.primary,
      ),
    );
  }
}

/// fresh.css `.x-orb` on a screen's row: a 40 pt grey disc holding an
/// 18 pt glyph (drawn over a 20 viewBox); light grey and black when chosen.
class PickGlyphOrb extends StatelessWidget {
  const PickGlyphOrb({required this.icon, required this.on, super.key});

  final SvgGenImage icon;
  final bool on;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppMotion.resolve(context, AppMotion.colorChange),
      curve: AppMotion.cssEase,
      width: 40.w,
      height: 40.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: on ? AppColor.selected2 : AppColor.progressTrack,
        shape: BoxShape.circle,
      ),
      child: AppSvgIcon(
        icon,
        size: 18.r,
        color: on ? AppColor.onPrimary : AppColor.white,
      ),
    );
  }
}

/// fresh.css `.x-track-none`: the "None" soundtrack's quiet tile, a circle
/// struck through; light grey on the chosen row.
class NoTrackTile extends StatelessWidget {
  const NoTrackTile({required this.on, super.key});

  final bool on;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44.w,
      height: 44.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: on ? AppColor.selected2 : AppColor.progressTrack,
        borderRadius: BorderRadius.all(Radius.circular(12.r)),
      ),
      child: AppSvgIcon(
        Assets.icons.onboarding.none,
        size: 20.r,
        color: on ? AppColor.onPrimary : AppColor.textGrey,
      ),
    );
  }
}
