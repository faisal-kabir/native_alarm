import 'package:eala/core/theme/app_color.dart';
import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/app_motion.dart';
import 'package:eala/main.dart';
import 'package:eala/features/onboarding/presentation/widgets/waveform.dart';
import 'package:eala/features/onboarding/presentation/widgets/negative_margin.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

const _quick = Duration(milliseconds: 180);
const _scrubBars = SpringDescription(mass: 1, stiffness: 420, damping: 30);
const _scrubKnob = SpringDescription(mass: 1, stiffness: 500, damping: 28);
const _offFade = Duration(milliseconds: 300);

/// `ScrubWave.jsx` (`flat`, as both players draw it): the waveform as the
/// playback control. Tap it to jump, drag it to scrub. A drag reports
/// [onStart], then [onSeek] with each move (seconds), then [onEnd]; the
/// screen pauses and resumes the voice. The touch area is 52 pt though the
/// bars are [height]. Arrow keys and assistive tech move five seconds.
class ScrubWave extends StatefulWidget {
  const ScrubWave({
    required this.id,
    required this.duration,
    required this.position,
    required this.progress,
    required this.onStart,
    required this.onSeek,
    required this.onEnd,
    super.key,
    this.playing = false,
    this.enabled = true,
    this.muted = false,
    this.tick = 0,
    this.bars = 40,
    this.height = 34,
    this.label,
  });

  /// The message, for its bars.
  final String id;

  /// Seconds.
  final double duration;
  final double position;

  /// 0–1, as the screen computes it.
  final double progress;
  final VoidCallback onStart;
  final ValueChanged<double> onSeek;
  final VoidCallback onEnd;
  final bool playing;

  /// False before the voice has started: no playhead, the clock at 0.
  final bool enabled;
  final bool muted;
  final double tick;
  final int bars;
  final double height;
  final String? label;

  /// Short of the very end, so letting go always lets the last words play.
  static const maxFraction = 0.985;

  /// Seconds an arrow key moves.
  static const step = 5.0;

  @override
  State<ScrubWave> createState() => _ScrubWaveState();
}

/// `m:ss`, as the clocks under the bars read.
String _clock(double seconds) {
  final t = seconds < 0 ? 0 : seconds.floor();
  return '${t ~/ 60}:${(t % 60).toString().padLeft(2, '0')}';
}

class _ScrubWaveState extends State<ScrubWave> with TickerProviderStateMixin {
  // Each animates 0 (at rest) → 1 (held): bars rise, line and knob appear.
  late final AnimationController _bars = AnimationController.unbounded(
    vsync: this,
  );
  late final AnimationController _dim = AnimationController.unbounded(
    vsync: this,
    value: widget.muted ? 1 : 0,
  );
  late final AnimationController _line = AnimationController(
    vsync: this,
    duration: _quick,
  );
  late final AnimationController _knob = AnimationController.unbounded(
    vsync: this,
  );
  final FocusNode _focus = FocusNode(debugLabel: 'ScrubWave');

  bool _dragging = false;
  int? _pointer;
  int _lastBar = -1;

  @override
  void didUpdateWidget(ScrubWave oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.muted != oldWidget.muted) {
      _spring(_dim, _scrubBars, widget.muted ? 1 : 0);
    }
  }

  @override
  void dispose() {
    _bars.dispose();
    _dim.dispose();
    _line.dispose();
    _knob.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _spring(AnimationController c, SpringDescription s, double to) {
    if (MediaQuery.disableAnimationsOf(context)) {
      c.value = to;
      return;
    }
    c.animateWith(SpringSimulation(s, c.value, to, c.velocity));
  }

  void _setDragging(bool held) {
    setState(() => _dragging = held);
    _spring(_bars, _scrubBars, held ? 1 : 0);
    _spring(_knob, _scrubKnob, held ? 1 : 0);
    if (MediaQuery.disableAnimationsOf(context)) {
      _line.value = held ? 1 : 0;
    } else if (held) {
      _line.forward();
    } else {
      _line.reverse();
    }
  }

  double _fraction(double x, double width) =>
      (x / width).clamp(0, ScrubWave.maxFraction);

  void _move(double x, double width) {
    final f = _fraction(x, width);
    widget.onSeek(f * widget.duration);
    // A faint tick as each few bars pass under the finger.
    final bar = (f * widget.bars / 3).floor();
    if (bar != _lastBar) {
      _lastBar = bar;
      HapticFeedback.selectionClick().ignore();
    }
  }

  void _down(PointerDownEvent e, double width) {
    if (!widget.enabled || _pointer != null) return;
    _pointer = e.pointer;
    _lastBar = -1;
    _setDragging(true);
    widget.onStart();
    _move(e.localPosition.dx, width);
  }

  void _drag(PointerMoveEvent e, double width) {
    if (e.pointer == _pointer) _move(e.localPosition.dx, width);
  }

  void _up(PointerEvent e) {
    if (e.pointer != _pointer) return;
    _pointer = null;
    _setDragging(false);
    widget.onEnd();
  }

  void _seekBy(double seconds) {
    final max = widget.duration * ScrubWave.maxFraction;
    widget.onSeek((widget.position + seconds).clamp(0, max));
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent e) {
    if (!widget.enabled || (e is! KeyDownEvent && e is! KeyRepeatEvent)) {
      return KeyEventResult.ignored;
    }
    final max = widget.duration * ScrubWave.maxFraction;
    final to = switch (e.logicalKey) {
      LogicalKeyboardKey.arrowLeft ||
      LogicalKeyboardKey.arrowDown => widget.position - ScrubWave.step,
      LogicalKeyboardKey.arrowRight ||
      LogicalKeyboardKey.arrowUp => widget.position + ScrubWave.step,
      LogicalKeyboardKey.home => 0.0,
      LogicalKeyboardKey.end => max,
      _ => null,
    };
    if (to == null) return KeyEventResult.ignored;
    widget.onSeek(to.clamp(0, max));
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.enabled;
    final position = enabled ? widget.position : 0.0;
    final shown = enabled ? widget.progress : 0.0;
    final valueText = '${_clock(position)} of ${_clock(widget.duration)}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          slider: true,
          enabled: enabled,
          label: widget.label ?? appLanguage(context).onboarding_hear_position,
          value: valueText,
          increasedValue: valueText,
          decreasedValue: valueText,
          onIncrease: enabled ? () => _seekBy(ScrubWave.step) : null,
          onDecrease: enabled ? () => _seekBy(-ScrubWave.step) : null,
          child: Focus(
            focusNode: _focus,
            canRequestFocus: enabled,
            onKeyEvent: _onKey,
            child: ExcludeSemantics(
              child: SizedBox(
                height: 52.h,
                child: LayoutBuilder(
                  builder: (context, box) =>
                      _surface(box.maxWidth, shown, enabled),
                ),
              ),
            ),
          ),
        ),
        // `margin-top: -4px`: the clocks tuck up under the touch area.
        NegativeMargin(
          top: 4.h,
          child: ExcludeSemantics(
            child: _Clocks(
              elapsed: _clock(position),
              left: '−${_clock(widget.duration - position)}',
              held: _dragging,
            ),
          ),
        ),
      ],
    );
  }

  Widget _surface(double width, double shown, bool enabled) {
    final accent = AppColor.primary;
    final surface = Listener(
      behavior: HitTestBehavior.opaque,
      onPointerDown: (e) => _down(e, width),
      onPointerMove: (e) => _drag(e, width),
      onPointerUp: _up,
      onPointerCancel: _up,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // The bars rise a little under the finger, so it is felt to hold.
          AnimatedBuilder(
            animation: Listenable.merge([_bars, _dim]),
            builder: (context, child) => Opacity(
              opacity: (1 - 0.55 * _dim.value).clamp(0, 1),
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.diagonal3Values(
                  1,
                  1 + 0.35 * _bars.value,
                  1,
                ),
                child: child,
              ),
            ),
            child: Waveform(
              id: widget.id,
              progress: shown,
              playing: widget.playing && !_dragging && !widget.muted,
              bars: widget.bars,
              height: widget.height,
              tick: widget.tick,
            ),
          ),
          // The playhead: a line of light that grows a handle when held.
          Positioned(
            left: shown * width,
            top: 7.h,
            bottom: 7.h,
            width: 0,
            child: IgnorePointer(
              child: AnimatedOpacity(
                opacity: enabled ? 1 : 0,
                duration: _dragging
                    ? Duration.zero
                    : AppMotion.resolve(context, _offFade),
                curve: AppMotion.cssEase,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: -1.5.w,
                      top: 0,
                      bottom: 0,
                      width: 3.w,
                      child: AnimatedBuilder(
                        animation: _line,
                        builder: (context, child) {
                          final t = AppMotion.framerDefaultEase.transform(
                            _line.value,
                          );
                          return Opacity(
                            opacity: t,
                            child: Transform.scale(
                              scale: 0.6 + 0.4 * t,
                              child: child,
                            ),
                          );
                        },
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: accent,
                            borderRadius: BorderRadius.all(
                              Radius.circular(2.r),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: -7.w,
                      top: -6.h,
                      width: 14.w,
                      height: 14.h,
                      child: AnimatedBuilder(
                        animation: _knob,
                        builder: (context, child) => Opacity(
                          opacity: _knob.value.clamp(0, 1),
                          child: Transform.scale(
                            scale: 0.4 + 0.6 * _knob.value,
                            child: child,
                          ),
                        ),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
    if (!enabled) return surface;
    // `touch-action: none`: a drag that starts here is a scrub, never a
    // scroll of whatever holds it.
    return RawGestureDetector(
      gestures: {
        EagerGestureRecognizer:
            GestureRecognizerFactoryWithHandlers<EagerGestureRecognizer>(
              EagerGestureRecognizer.new,
              (_) {},
            ),
      },
      child: surface,
    );
  }
}

/// Where you are and how long is left; lit while held.
class _Clocks extends StatelessWidget {
  const _Clocks({
    required this.elapsed,
    required this.left,
    required this.held,
  });

  final String elapsed;
  final String left;
  final bool held;

  @override
  Widget build(BuildContext context) {
    final accent = AppColor.primary;
    final muted = AppColor.waveMuted;
    return TweenAnimationBuilder<Color?>(
      tween: ColorTween(end: held ? accent : muted),
      duration: AppMotion.resolve(context, AppMotion.fade),
      curve: AppMotion.cssEase,
      builder: (context, color, _) {
        // The weight snaps; only the colour eases.
        final style = appTheme(context).textTheme.bodyMedium!
            .copyWith(
              fontSize: 13.spMin,
              fontWeight: held ? FontWeight.w600 : FontWeight.w400,
              fontFeatures: const [FontFeature.tabularFigures()],
              color: color,
            )
            .inter;
        return Padding(
          padding: REdgeInsets.symmetric(horizontal: 1),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(elapsed, style: style),
              Text(left, style: style),
            ],
          ),
        );
      },
    );
  }
}
