import 'package:flutter/widgets.dart';

import '../../../../core/theme/app_color.dart';
import '../../../../core/widgets/app_svg_icon.dart';
import '../../../../gen/assets.gen.dart';

/// The alarm clock the onboarding's phone demo and Alarm access draw: its body
/// in [color] (the icon's colour when null), its hands always black.
class AlarmClockIcon extends StatelessWidget {
  const AlarmClockIcon({super.key, required this.size, this.color});

  /// Already scaled by the caller (e.g. `18.r`).
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      AppSvgIcon(Assets.icons.onboarding.alarmClock, size: size, color: color),
      AppSvgIcon(
        Assets.icons.onboarding.alarmClockHands,
        size: size,
        color: AppColor.onPrimary,
      ),
    ],
  );
}
