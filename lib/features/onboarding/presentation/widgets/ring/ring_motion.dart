import 'package:eala/core/theme/app_motion.dart';

import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

const _ringIn = Duration(milliseconds: 350);
const _ringSwapReduced = Duration(milliseconds: 200);
const _ringSwap = Duration(milliseconds: 550);
const _ringSwapShift = 0.6;
const _ringSwapBlur = 6.0;

/// The ring screen's fade in.
class RingFadeIn extends StatefulWidget {
  const RingFadeIn({required this.child, super.key});

  final Widget child;

  @override
  State<RingFadeIn> createState() => _FadeInState();
}

class _FadeInState extends State<RingFadeIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: _ringIn,
  )..forward().ignore();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: CurvedAnimation(parent: _c, curve: AppMotion.framerDefaultEase),
    child: widget.child,
  );
}

/// A label that changes in place (`Swap`): the old words lift away as the
/// new ones rise in, so a change on a still screen is seen. A fade when
/// reduced.
class RingSwap extends StatelessWidget {
  const RingSwap({required this.text, required this.style, super.key});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    return ClipRect(
      child: AnimatedSwitcher(
        duration: reduced ? _ringSwapReduced : _ringSwap,
        switchInCurve: AppMotion.easeOut,
        switchOutCurve: AppMotion.easeOut.flipped,
        layoutBuilder: (current, previous) => Stack(
          alignment: Alignment.center,
          children: [...previous, ?current],
        ),
        transitionBuilder: (child, animation) {
          final incoming = child.key == ValueKey(text);
          return AnimatedBuilder(
            animation: animation,
            child: child,
            builder: (context, child) {
              final v = animation.value;
              if (reduced) return Opacity(opacity: v, child: child);
              final shift = (1 - v) * _ringSwapShift;
              final blur = (1 - v) * _ringSwapBlur;
              return FractionalTranslation(
                translation: Offset(0, incoming ? shift : -shift),
                child: Opacity(
                  opacity: v,
                  child: blur > 0.01
                      ? ImageFiltered(
                          imageFilter: ui.ImageFilter.blur(
                            sigmaX: blur,
                            sigmaY: blur,
                          ),
                          child: child,
                        )
                      : child,
                ),
              );
            },
          );
        },
        child: Text(
          text,
          key: ValueKey(text),
          style: style,
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
