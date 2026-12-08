import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/app_color.dart';

import 'dart:async';

import 'package:flutter/widgets.dart';

const _caretBlink = Duration(seconds: 1);
const _caretWidth = 2.0;
const _caretHeight = 17.0;

/// fresh.css `.x-caret`: the accent typing caret, 2 × 17, sitting 3 pt
/// under the baseline's line, blinking on and off each half second
/// (steady under reduced motion).
class BlinkCaret extends StatefulWidget {
  const BlinkCaret({super.key});

  @override
  State<BlinkCaret> createState() => _BlinkCaretState();
}

class _BlinkCaretState extends State<BlinkCaret>
    with SingleTickerProviderStateMixin {
  late final AnimationController _blink = AnimationController(
    vsync: this,
    duration: _caretBlink,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _blink
        ..stop()
        ..value = 0;
    } else if (!_blink.isAnimating) {
      _blink.repeat().ignore();
    }
  }

  @override
  void dispose() {
    _blink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Padding(
        padding: REdgeInsets.only(left: 2),
        child: AnimatedBuilder(
          animation: _blink,
          builder: (context, child) => Opacity(
            // `steps(1)`: on for the first half, off for the second.
            opacity: _blink.value < 0.5 ? 1 : 0,
            child: child,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColor.primary,
              borderRadius: BorderRadius.all(Radius.circular(1.r)),
            ),
            child: SizedBox(width: _caretWidth.w, height: _caretHeight.h),
          ),
        ),
      ),
    );
  }
}
