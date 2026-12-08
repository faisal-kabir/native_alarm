import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/gen/assets.gen.dart';
import 'package:eala/core/widgets/app_svg_icon.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/widgets.dart';

/// Act 2's badges: kit.jsx `Badge` with each screen's inline 22 pt glyph,
/// drawn black on the white disc, 2 pt strokes.
enum Act2Badge {
  /// Name: a head and shoulders.
  person,

  /// Goal: a target.
  target,

  /// In your words: a pencil.
  pencil,

  /// Why: a heart.
  heart;

  SvgGenImage get icon => switch (this) {
    person => Assets.icons.settings.user,
    target => Assets.icons.detail.target,
    pencil => Assets.icons.pencil,
    heart => Assets.icons.detail.heart,
  };
}

/// [badge] on its disc.
class Act2BadgeView extends StatelessWidget {
  const Act2BadgeView(this.badge, {super.key});

  final Act2Badge badge;

  @override
  Widget build(BuildContext context) => OnboardingInApp.of(context)
      ? const SizedBox.shrink()
      : StepBadge(
          child: AppSvgIcon(badge.icon, size: 22.r, color: AppColor.onPrimary),
        );
}
