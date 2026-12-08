import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/core/theme/app_color.dart';

import 'dart:async';

import 'package:eala/core/utils/keyframes.dart';
import 'package:eala/core/widgets/app_svg_icon.dart';
import 'package:eala/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/widgets.dart';

const _islandBeat = Duration(milliseconds: 500);
const _islandBeatScale = 1.15;

/// The padlock in the Dynamic Island while the phone is locked
/// (`IslandLock`), widened by the lock as iOS draws it, with a faint rim. It
/// gives a beat when [unlocking] starts.
class IslandLock extends StatefulWidget {
  const IslandLock({required this.unlocking, super.key});

  final bool unlocking;

  /// From the top of the screen.
  static const double top = 10;

  @override
  State<IslandLock> createState() => _IslandLockState();
}

class _IslandLockState extends State<IslandLock>
    with SingleTickerProviderStateMixin {
  late final AnimationController _beat = AnimationController(
    vsync: this,
    duration: _islandBeat,
  );

  @override
  void didUpdateWidget(IslandLock old) {
    super.didUpdateWidget(old);
    if (widget.unlocking && !old.unlocking) {
      if (MediaQuery.disableAnimationsOf(context)) return;
      _beat.forward(from: 0).ignore();
    }
  }

  @override
  void dispose() {
    _beat.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: 170.w,
        height: 40.h,
        padding: REdgeInsets.only(left: 16),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: AppColor.onPrimary,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: AppColor.barTrack, width: 1.5.r),
        ),
        child: AnimatedBuilder(
          animation: _beat,
          builder: (context, child) => Transform.scale(
            scale: keyframes(
              [1, _islandBeatScale, 1],
              _beat.value,
              curve: AppMotion.framerEaseInOut,
            ),
            child: child,
          ),
          child: AppSvgIcon(
            Assets.icons.onboarding.lock,
            size: 17.r,
            color: AppColor.white,
          ),
        ),
      ),
    );
  }
}
