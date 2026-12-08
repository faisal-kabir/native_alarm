import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../main.dart';
import '../constants/app_constant.dart';
import '../theme/app_color.dart';
import '../theme/app_motion.dart';

/// The main button at the bottom of a screen: a 56-tall pill, orange with black text
/// when [enabled], grey with dim text when not (never a faded orange); the change of
/// colour is animated. [quiet] is the low-key enabled look ([disabledColor] with white
/// text, e.g. "Skip for now"), [light] is white with black text ("Continue with
/// Apple"), and [danger] is the quiet look with red, regular-weight text ("Delete
/// Alarm"). [leading] sits 8 before the words (a sign-in mark). It shrinks to 96.5 %
/// while pressed.
class PillButton extends StatefulWidget {
  const PillButton({
    super.key,
    required this.label,
    required this.enabled,
    this.quiet = false,
    this.danger = false,
    this.light = false,
    this.leading,
    this.disabledColor = AppColor.surfaceSecondary,
    this.onPressed,
  });

  final String label;
  final bool enabled;
  final bool quiet;
  final bool danger;
  final bool light;
  final Widget? leading;

  /// The fill while not [enabled] (and of [quiet]); `AppColor.slotFree` inside a
  /// sheet, whose own fill is a lighter grey.
  final Color disabledColor;
  final VoidCallback? onPressed;

  @override
  State<PillButton> createState() => _PillButtonState();
}

class _PillButtonState extends State<PillButton> {
  bool _down = false;

  void _set(bool value) {
    if (widget.enabled && _down != value) setState(() => _down = value);
  }

  @override
  Widget build(BuildContext context) {
    final on = widget.enabled;
    final colors = AppMotion.resolve(context, AppMotion.colorChange);
    final (fill, ink) = !on
        ? (widget.disabledColor, AppColor.textGreyDim)
        : widget.light
        ? (AppColor.white, AppColor.onPrimary)
        : widget.danger
        ? (widget.disabledColor, AppColor.danger)
        : widget.quiet
        ? (widget.disabledColor, AppColor.textColor)
        : (AppColor.primary, AppColor.onPrimary);
    return Semantics(
      button: true,
      enabled: on,
      label: widget.label,
      excludeSemantics: true,
      child: GestureDetector(
        onTapDown: (_) => _set(true),
        onTapUp: (_) => _set(false),
        onTapCancel: () => _set(false),
        onTap: on ? widget.onPressed : null,
        child: AnimatedScale(
          scale: _down ? AppMotion.pressScale : 1,
          duration: AppMotion.resolve(context, AppMotion.press),
          curve: AppMotion.pressCurve,
          child: AnimatedContainer(
            duration: colors,
            curve: AppMotion.cssEase,
            height: 56.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: fill,
              borderRadius: BorderRadius.circular(AppConstant.pillRadius),
            ),
            child: AnimatedDefaultTextStyle(
              duration: colors,
              curve: AppMotion.cssEase,
              style: appTheme(context).textTheme.titleMedium!.copyWith(
                fontWeight: widget.danger ? FontWeight.w400 : null,
                color: ink,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 8.w,
                children: [?widget.leading, Text(widget.label)],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
