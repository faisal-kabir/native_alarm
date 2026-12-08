import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/core/theme/app_motion.dart';

import 'dart:math' as math;

import 'package:eala/features/onboarding/presentation/widgets/waveform_shape.dart';
import 'package:flutter/widgets.dart';

/// `Waveform.jsx`: a voice message as a row of bars, from [waveformFor].
/// Bars left of the playhead read as played (orange); while [playing], the
/// bars round the head breathe with [tick] so the voice feels alive.
///
/// Unplayed bars are the night theme's lilac grey: every screen that plays
/// a message (the wake-up, onboarding's first message) is outside `.ios`.
class Waveform extends StatelessWidget {
  const Waveform({
    required this.id,
    super.key,
    this.progress = 0,
    this.playing = false,
    this.bars = 44,
    this.height = 40,
    this.tick = 0,
  });

  /// The message the bars are drawn from: the same id, the same bars.
  final String id;

  /// 0–1: how much has been played.
  final double progress;
  final bool playing;
  final int bars;
  final double height;

  /// Advances while playing (the screens pass position × 6).
  final double tick;

  @override
  Widget build(BuildContext context) {
    final levels = waveformFor(id, bars: bars);
    final head = (progress * bars).floor();
    final accent = AppColor.primary;
    final rest = AppColor.waveBar;
    return SizedBox(
      height: height,
      child: ClipRect(
        child: Row(
          spacing: 2.5.w,
          children: [
            for (var i = 0; i < bars; i++)
              Expanded(
                child: _Bar(
                  height: math.max(
                    8,
                    levels[i] *
                        height *
                        (playing && (i - head).abs() < 3
                            ? 1 + math.sin((tick + i) * 0.9) * 0.22
                            : 1),
                  ),
                  // Played and the head both read `--gold` / `--first-light`,
                  // which every player sets to the accent.
                  color: i < head || (playing && i == head) ? accent : rest,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// One bar: its colour eases over 0.2 s, its height follows at once.
class _Bar extends StatelessWidget {
  const _Bar({required this.height, required this.color});

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TweenAnimationBuilder<Color?>(
        tween: ColorTween(end: color),
        duration: AppMotion.resolve(context, AppMotion.fade),
        curve: AppMotion.cssEase,
        builder: (context, color, _) => Container(
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.all(Radius.circular(2.r)),
          ),
        ),
      ),
    );
  }
}
