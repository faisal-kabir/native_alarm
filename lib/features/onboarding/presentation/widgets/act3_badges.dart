import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/gen/assets.gen.dart';
import 'package:eala/core/widgets/app_svg_icon.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/features/onboarding/presentation/widgets/onboarding_screen.dart';
import 'package:flutter/widgets.dart';

/// Act 3's badges: kit.jsx `Badge` with each screen's inline 22 pt glyph,
/// drawn black on the white disc, 2 pt strokes with round joins.
enum Act3Badge {
  /// Alarm access: a bell.
  bell,

  /// Notifications: a shield.
  shield;

  SvgGenImage get icon => switch (this) {
    bell => Assets.icons.settings.bell,
    shield => Assets.icons.settings.shield,
  };
}

/// [badge] on its disc.
class Act3BadgeView extends StatelessWidget {
  const Act3BadgeView(this.badge, {super.key});

  final Act3Badge badge;

  @override
  Widget build(BuildContext context) => StepBadge(
    child: AppSvgIcon(badge.icon, size: 22.r, color: AppColor.onPrimary),
  );
}
