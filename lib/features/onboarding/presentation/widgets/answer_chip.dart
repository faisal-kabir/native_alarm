import 'package:flutter/services.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/main.dart';
import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/core/widgets/pressable.dart';
import 'package:flutter/widgets.dart';

const _chipHeight = 42.0;
const _chipPadding = 16.0;
const _full = Radius.circular(999);
const _chipGap = 8.0;

/// fresh.css `.x-chip`: a pill, 40 tall inside a 1 pt edge, 16 pt in from
/// each side, 15 / 500. White with black words when [on] (when given; a
/// chip with no [on] is an action, such as a suggestion).
class AnswerChip extends StatelessWidget {
  const AnswerChip(
    this.label, {
    required this.onTap,
    this.on,
    this.accent = false,
    super.key,
  });

  final String label;
  final bool? on;

  /// Words in the accent (Topic's More).
  final bool accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final chosen = on ?? false;
    final duration = AppMotion.resolve(context, AppMotion.colorChange);
    return Semantics(
      selected: on,
      child: Pressable(
        onTap: () {
          HapticFeedback.lightImpact().ignore();
          onTap();
        },
        semanticLabel: label,
        pressedScale: AppMotion.pressScale,
        duration: AppMotion.press,
        curve: AppMotion.pressCurve,
        child: AnimatedContainer(
          duration: duration,
          curve: AppMotion.cssEase,
          height: _chipHeight.h,
          padding: REdgeInsets.symmetric(horizontal: _chipPadding),
          decoration: BoxDecoration(
            color: chosen ? AppColor.white : AppColor.cardDeep,
            border: Border.all(
              color: chosen ? AppColor.white : AppColor.cardEdge,
            ),
            borderRadius: const BorderRadius.all(_full),
          ),
          child: Center(
            widthFactor: 1,
            child: ExcludeSemantics(
              child: AnimatedDefaultTextStyle(
                duration: duration,
                curve: AppMotion.cssEase,
                style: appTheme(context).textTheme.bodyMedium!
                    .copyWith(
                      fontSize: 15.spMin,
                      fontWeight: Dimension.textMedium,
                      color: chosen
                          ? AppColor.onPrimary
                          : (accent ? AppColor.primary : AppColor.white),
                    )
                    .inter,
                child: Text(label),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Act2.jsx `Pyramid`: suggestion chips as a flipped pyramid, the wider
/// row on top and the rest centred under it (three: two, then one). A row
/// too wide still wraps. [items] are (label, words filled in).
class ChipPyramid extends StatelessWidget {
  const ChipPyramid({required this.items, required this.onPick, super.key});

  final List<(String, String)> items;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    final top = (items.length + 1) ~/ 2;
    final rows = [
      items.sublist(0, top),
      items.sublist(top),
    ].where((r) => r.isNotEmpty);
    return Column(
      spacing: _chipGap.h,
      children: [
        for (final row in rows)
          Wrap(
            alignment: WrapAlignment.center,
            spacing: _chipGap.w,
            runSpacing: _chipGap.h,
            children: [
              for (final (label, fill) in row)
                AnswerChip(label, onTap: () => onPick(fill)),
            ],
          ),
      ],
    );
  }
}
