import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../gen/assets.gen.dart';
import '../theme/app_color.dart';
import '../theme/app_motion.dart';
import 'app_svg_icon.dart';

/// The round 36 play / pause button for audio previews (voices, sounds). A white ▶
/// on a soft grey disc when idle; orange with a black glyph when [filled] (its row
/// is chosen) or [playing]. Playing, it shows ⏸ with a faint halo and, given
/// [progress], a lighter wedge sweeping clockwise from 12 o'clock as the clip runs.
/// It shrinks to 92 % while pressed.
class PlayButton extends StatefulWidget {
  const PlayButton({
    super.key,
    required this.label,
    required this.filled,
    required this.playing,
    required this.onTap,
    this.progress,
  });

  /// Screen reader label ("Hear Astra" / "Stop Astra").
  final String label;
  final bool filled;
  final bool playing;
  final VoidCallback onTap;

  /// 0-1 through the clip while [playing].
  final ValueListenable<double>? progress;

  @override
  State<PlayButton> createState() => _PlayButtonState();
}

class _PlayButtonState extends State<PlayButton> {
  bool _held = false;

  void _hold(bool held) {
    if (held != _held) setState(() => _held = held);
  }

  @override
  Widget build(BuildContext context) {
    final lit = widget.filled || widget.playing;
    final ink = lit ? AppColor.onPrimary : AppColor.white;
    final progress = widget.progress;
    return Semantics(
      button: true,
      label: widget.label,
      excludeSemantics: true,
      onTap: widget.onTap,
      child: Listener(
        onPointerDown: (_) => _hold(true),
        onPointerUp: (_) => _hold(false),
        onPointerCancel: (_) => _hold(false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: _held ? 0.92 : 1,
            duration: AppMotion.resolve(
              context,
              const Duration(milliseconds: 200),
            ),
            curve: AppMotion.cssEase,
            child: AnimatedContainer(
              duration: AppMotion.resolve(
                context,
                const Duration(milliseconds: 250),
              ),
              curve: AppMotion.cssEase,
              width: 36.r,
              height: 36.r,
              decoration: BoxDecoration(
                color: lit ? AppColor.primary : AppColor.progressTrack,
                shape: BoxShape.circle,
                boxShadow: widget.playing
                    ? [BoxShadow(color: AppColor.appIconRim, spreadRadius: 5.r)]
                    : null,
              ),
              child: ClipOval(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (widget.playing && progress != null)
                      RepaintBoundary(
                        child: CustomPaint(painter: _SweepPainter(progress)),
                      ),
                    Center(
                      child: Padding(
                        // The ▶'s optical centre sits a touch right.
                        padding: EdgeInsets.only(
                          left: widget.playing ? 0 : 1.r,
                        ),
                        child: AppSvgIcon(
                          widget.playing
                              ? Assets.icons.voice.pause
                              : Assets.icons.voice.play,
                          size: 12.r,
                          color: ink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The played part of the clip: a wedge from 12 o'clock, clockwise. Repaints
/// from [progress] alone, never rebuilding the button.
class _SweepPainter extends CustomPainter {
  _SweepPainter(this.progress) : super(repaint: progress);

  final ValueListenable<double> progress;

  @override
  void paint(Canvas canvas, Size size) {
    final p = progress.value.clamp(0.0, 1.0);
    if (p <= 0) return;
    canvas.drawArc(
      Rect.fromCircle(
        center: size.center(Offset.zero),
        radius: size.longestSide,
      ),
      -math.pi / 2,
      p * 2 * math.pi,
      true,
      Paint()..color = AppColor.playSweep,
    );
  }

  @override
  bool shouldRepaint(_SweepPainter old) => old.progress != progress;
}
