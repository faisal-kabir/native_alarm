import 'package:eala/core/theme/app_color.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/main.dart';
import 'package:flutter/widgets.dart';

/// fresh.css `.x-section`: a small uppercase heading over a group of
/// choices (VOICE, TONE), set in 4 pt.
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.only(left: 4),
      child: Semantics(
        header: true,
        child: Text(
          label.toUpperCase(),
          style: appTheme(context).textTheme.bodyMedium!
              .copyWith(
                fontSize: 13.spMin,
                fontWeight: Dimension.textMedium,
                letterSpacing: 0.4,
                color: AppColor.textGrey,
              )
              .inter,
        ),
      ),
    );
  }
}
