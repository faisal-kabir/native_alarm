import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../main.dart';
import '../theme/app_color.dart';
import '../theme/app_motion.dart';
import '../theme/css_shadow.dart';
import '../theme/dimension.dart';

const _thumbSpring = SpringDescription(mass: 1, stiffness: 520, damping: 40);
const _inkChange = Duration(milliseconds: 250);

/// A row of choices on a 40-tall grey track: the chosen one sits on a white pill
/// with black words that springs to the next choice; the others are grey. A long
/// label shrinks to fit rather than clip.
class SegmentedControl extends StatefulWidget {
  const SegmentedControl({
    super.key,
    required this.value,
    required this.options,
    required this.onChanged,
    required this.label,
  });

  /// The chosen index into [options].
  final int value;
  final List<String> options;
  final ValueChanged<int> onChanged;

  /// What a screen reader calls the whole control.
  final String label;

  @override
  State<SegmentedControl> createState() => _SegmentedControlState();
}

class _SegmentedControlState extends State<SegmentedControl>
    with SingleTickerProviderStateMixin {
  late final AnimationController _at = AnimationController.unbounded(
    vsync: this,
    value: widget.value.toDouble(),
  );

  @override
  void didUpdateWidget(SegmentedControl old) {
    super.didUpdateWidget(old);
    final target = widget.value.toDouble();
    if (target == _at.value && !_at.isAnimating) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _at.value = target;
      return;
    }
    _at.animateWith(
      SpringSimulation(_thumbSpring, _at.value, target, _at.velocity),
    );
  }

  @override
  void dispose() {
    _at.dispose();
    super.dispose();
  }

  void _choose(int i) {
    if (i == widget.value) return;
    HapticFeedback.lightImpact().ignore();
    widget.onChanged(i);
  }

  @override
  Widget build(BuildContext context) {
    final n = widget.options.length;
    final gap = 2.w;
    final style = appTheme(context).textTheme.bodyMedium!.copyWith(
      fontSize: 13.spMin,
      fontWeight: Dimension.textSemiBold,
      letterSpacing: -0.1,
    );
    return Semantics(
      label: widget.label,
      container: true,
      explicitChildNodes: true,
      child: Container(
        height: 40.h,
        padding: REdgeInsets.all(3),
        decoration: BoxDecoration(
          color: AppColor.surfaceSecondary,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: LayoutBuilder(
          builder: (context, box) {
            final w = (box.maxWidth - gap * (n - 1)) / n;
            return Stack(
              children: [
                AnimatedBuilder(
                  animation: _at,
                  builder: (context, child) => Positioned(
                    left: _at.value * (w + gap),
                    top: 0,
                    bottom: 0,
                    width: w,
                    child: child!,
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColor.white,
                      borderRadius: BorderRadius.circular(11.r),
                      boxShadow: [cssShadow(AppColor.segShadow, y: 1, blur: 3)],
                    ),
                  ),
                ),
                Row(
                  spacing: gap,
                  children: [
                    for (var i = 0; i < n; i++)
                      SizedBox(
                        width: w,
                        child: Semantics(
                          inMutuallyExclusiveGroup: true,
                          checked: i == widget.value,
                          button: true,
                          label: widget.options[i],
                          excludeSemantics: true,
                          onTap: () => _choose(i),
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => _choose(i),
                            child: Center(
                              child: AnimatedDefaultTextStyle(
                                duration: AppMotion.resolve(
                                  context,
                                  _inkChange,
                                ),
                                curve: AppMotion.cssEase,
                                style: style.copyWith(
                                  color: i == widget.value
                                      ? AppColor.onPrimary
                                      : AppColor.textGrey,
                                ),
                                child: Padding(
                                  padding: REdgeInsets.symmetric(horizontal: 4),
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      widget.options[i],
                                      maxLines: 1,
                                      softWrap: false,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
