import 'package:eala/core/theme/app_motion.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

const _press = Duration(milliseconds: 140);

/// A tap target with the prototype's CSS `:active` feedback: while the
/// finger is down the child scales to [pressedScale] and/or its background
/// becomes [pressedColor]. Feedback shows on finger-down, in the same frame.
///
/// Like `:active`, it follows the pointer, not the tap: a finger on a control
/// inside it (a switch in a card) presses it too, and a finger that moves
/// past the touch slop (a scroll starting) lets it go.
///
/// [onTap] null means disabled: no feedback, no tap.
class Pressable extends StatefulWidget {
  const Pressable({
    required this.child,
    required this.onTap,
    super.key,
    this.pressedScale = 1,
    this.pressedColor,
    this.color,
    this.borderRadius,
    this.duration = _press,
    this.curve = AppMotion.easeOut,
    this.colorDuration,
    this.colorCurve,
    this.semanticLabel,
    this.isButton = true,
  });

  final Widget child;
  final VoidCallback? onTap;

  /// CSS `transform: scale(…)` under `:active`. 1 = no scale.
  final double pressedScale;

  /// Background under `:active`; [color] at rest.
  final Color? pressedColor;
  final Color? color;
  final BorderRadius? borderRadius;

  /// The CSS transition on the pressed property.
  final Duration duration;
  final Curve curve;

  /// The background's own transition, when CSS gives it a different one
  /// (`.ios .card-tap`: transform 0.35 s, background 0.2 s). Defaults to
  /// [duration] / [curve].
  final Duration? colorDuration;
  final Curve? colorCurve;

  final String? semanticLabel;

  /// Whether to announce this as a button. False when the child already
  /// carries its own semantics (a switch, a selectable option).
  final bool isButton;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _pressed = false;
  int? _pointer;
  Offset _origin = Offset.zero;

  void _setPressed(bool pressed) {
    if (widget.onTap == null || pressed == _pressed) return;
    setState(() => _pressed = pressed);
  }

  void _down(PointerDownEvent e) {
    if (_pointer != null) return;
    _pointer = e.pointer;
    _origin = e.position;
    _setPressed(true);
  }

  void _move(PointerMoveEvent e) {
    if (e.pointer != _pointer) return;
    if ((e.position - _origin).distance > kTouchSlop) _setPressed(false);
  }

  void _up(PointerEvent e) {
    if (e.pointer != _pointer) return;
    _pointer = null;
    _setPressed(false);
  }

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.resolve(context, widget.duration);
    var child = widget.child;
    final hasBackground = widget.color != null || widget.pressedColor != null;
    if (hasBackground) {
      child = AnimatedContainer(
        duration: AppMotion.resolve(
          context,
          widget.colorDuration ?? widget.duration,
        ),
        curve: widget.colorCurve ?? widget.curve,
        decoration: BoxDecoration(
          color: _pressed
              ? (widget.pressedColor ?? widget.color)
              : widget.color,
          borderRadius: widget.borderRadius,
        ),
        child: child,
      );
    }
    if (widget.pressedScale != 1) {
      child = AnimatedScale(
        scale: _pressed ? widget.pressedScale : 1,
        duration: duration,
        curve: widget.curve,
        child: child,
      );
    }
    return Semantics(
      button: widget.isButton,
      enabled: widget.onTap != null,
      label: widget.semanticLabel,
      child: Listener(
        onPointerDown: _down,
        onPointerMove: _move,
        onPointerUp: _up,
        onPointerCancel: _up,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: child,
        ),
      ),
    );
  }
}
