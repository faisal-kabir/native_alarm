import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_color.dart';
import '../../../../core/widgets/cached_svg_icon.dart';
import '../../../../main.dart';
import '../../domain/entities/feeling.dart';

/// A feeling's own tint; grey when the server sent none.
Color feelingColor(Feeling f) =>
    f.color == null ? AppColor.textSecondary : Color(f.color!);

/// A feeling's icon (its server SVG, outline at rest or [filled]) in [color]; a plain
/// dot until it loads or when the server has none.
class FeelingIcon extends StatelessWidget {
  const FeelingIcon(
    this.feeling, {
    super.key,
    required this.size,
    this.color,
    this.filled = false,
  });

  final Feeling feeling;

  /// Already scaled by the caller (e.g. `23.r`).
  final double size;
  final Color? color;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final tint = color ?? feelingColor(feeling);
    final path = filled ? feeling.iconFilled : feeling.icon;
    final dot = SizedBox.square(
      dimension: size,
      child: Center(
        child: Container(
          width: size / 3,
          height: size / 3,
          decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
        ),
      ),
    );
    if (path == null || path.isEmpty) return dot;
    return CachedSvgIcon(path: path, size: size, color: tint, fallback: dot);
  }
}

/// The feeling as an update shows it: a small filled icon and its word in grey.
class FeelingTag extends StatelessWidget {
  const FeelingTag(this.feeling, {super.key});

  final Feeling feeling;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FeelingIcon(feeling, size: 15.r, filled: true),
        SizedBox(width: 6.w),
        Text(
          feeling.title,
          maxLines: 1,
          softWrap: false,
          style: appTheme(context).textTheme.bodyMedium!.copyWith(
            fontSize: 13.spMin,
            fontWeight: FontWeight.w500,
            height: 16 / 13,
            letterSpacing: 0,
            color: AppColor.textSecondary,
          ),
        ),
      ],
    );
  }
}

/// The feelings under an update. Tap to choose, tap again to clear.
class FeelingPicker extends StatelessWidget {
  const FeelingPicker({
    super.key,
    required this.feelings,
    required this.value,
    required this.onChanged,
  });

  final List<Feeling> feelings;
  final int? value;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final f in feelings)
          Expanded(
            child: _Choice(
              feeling: f,
              on: value == f.id,
              onTap: () {
                HapticFeedback.selectionClick();
                onChanged(value == f.id ? null : f.id);
              },
            ),
          ),
      ],
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice({required this.feeling, required this.on, required this.onTap});

  final Feeling feeling;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hue = feelingColor(feeling);
    final reduce = MediaQuery.disableAnimationsOf(context);
    final duration = reduce ? Duration.zero : const Duration(milliseconds: 200);
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: on,
      button: true,
      label: feeling.title,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: REdgeInsets.symmetric(vertical: 2),
          child: Column(
            children: [
              AnimatedScale(
                scale: on ? 1.08 : 1,
                duration: duration,
                curve: Curves.easeOut,
                child: AnimatedContainer(
                  width: 44.r,
                  height: 44.r,
                  duration: duration,
                  curve: Curves.easeOut,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: on ? hue : hue.withValues(alpha: 0.16),
                  ),
                  alignment: Alignment.center,
                  child: FeelingIcon(
                    feeling,
                    size: 23.r,
                    filled: on,
                    color: on ? AppColor.onPrimary : null,
                  ),
                ),
              ),
              SizedBox(height: 6.h),
              AnimatedDefaultTextStyle(
                duration: duration,
                style: appTheme(context).textTheme.bodyMedium!.copyWith(
                  fontSize: 13.spMin,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                  color: on ? AppColor.textColor : AppColor.textSecondary,
                ),
                child: Text(feeling.title, maxLines: 1, softWrap: false),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
