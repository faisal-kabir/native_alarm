import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../main.dart';
import '../theme/app_color.dart';
import '../theme/app_motion.dart';
import 'back_chevron.dart';

/// The top bar of a multi-step flow, 44 tall: a round grey back button, then a short
/// progress bar centred between it and a spacer of the button's width.
///
/// [progress] is 0..1 (how far through the flow the current step is); the white fill
/// grows in from 80 % of it when the bar arrives and slides to a new value over 1 s.
/// Null draws no bar (a screen with only a back button). [onBack] null hides the
/// button. [padding] is the gap to the screen's edges (none inside a padded screen).
class StepTopBar extends StatelessWidget {
  const StepTopBar({
    super.key,
    required this.progress,
    this.onBack,
    this.padding,
  });

  final double? progress;
  final VoidCallback? onBack;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final progress = this.progress;
    return Padding(
      padding: padding ?? REdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        height: 44.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AnimatedOpacity(
              opacity: onBack == null ? 0 : 1,
              duration: const Duration(milliseconds: 300),
              child: RoundBackButton(onTap: onBack),
            ),
            // Its own layer: the fill sliding does not repaint the back button.
            if (progress != null)
              Flexible(
                child: RepaintBoundary(child: _ProgressBar(progress: progress)),
              ),
            SizedBox(width: 42.r),
          ],
        ),
      ),
    );
  }
}

/// The back button on its own (a sheet or paywall corner): a raised grey disc with the
/// back chevron that shrinks a little while pressed.
class RoundBackButton extends StatefulWidget {
  const RoundBackButton({super.key, required this.onTap});

  final VoidCallback? onTap;

  @override
  State<RoundBackButton> createState() => _RoundBackButtonState();
}

class _RoundBackButtonState extends State<RoundBackButton> {
  bool _down = false;

  void _press(bool down) {
    if (widget.onTap != null && _down != down) setState(() => _down = down);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: appLanguage(context).common_back,
      excludeSemantics: true,
      onTap: widget.onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _press(true),
        onTapUp: (_) => _press(false),
        onTapCancel: () => _press(false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _down ? AppMotion.pressScale : 1,
          duration: AppMotion.resolve(context, AppMotion.press),
          curve: AppMotion.pressCurve,
          child: Container(
            width: 42.r,
            height: 42.r,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColor.cardColor,
              shape: BoxShape.circle,
            ),
            child: BackChevron(size: 18.r, color: AppColor.white),
          ),
        ),
      ),
    );
  }
}

/// The track, at most 220 wide and 4 tall, with the white fill.
class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    final p = progress.clamp(0.0, 1.0);
    final radius = BorderRadius.circular(2.r);
    return Semantics(
      label: appLanguage(context).common_progress,
      value: '${(p * 100).round()}%',
      child: Padding(
        padding: REdgeInsets.symmetric(horizontal: 16),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 220.w),
          child: ClipRRect(
            borderRadius: radius,
            child: Container(
              height: 4.h,
              color: AppColor.barTrack,
              alignment: Alignment.centerLeft,
              child: TweenAnimationBuilder<double>(
                // Grows in from 80 % of the first value, then follows changes.
                tween: Tween(begin: p * 0.8, end: p),
                duration: AppMotion.resolve(
                  context,
                  const Duration(seconds: 1),
                ),
                curve: AppMotion.easeOut,
                builder: (_, value, child) => FractionallySizedBox(
                  widthFactor: value,
                  heightFactor: 1,
                  child: child,
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: radius,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
