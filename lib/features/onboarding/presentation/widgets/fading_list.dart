import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:flutter/widgets.dart';

const _listFade = 36.0;

/// fresh.css `.x-voice-list`: a column of rows that scrolls inside its
/// screen, 8 pt apart, 28 pt of room under the last, fading out over its
/// last 36 pt.
class FadingList extends StatelessWidget {
  const FadingList({
    required this.label,
    required this.children,
    this.gap = 8,
    super.key,
  });

  /// What a screen reader calls the group.
  final String label;
  final List<Widget> children;

  /// Between two children (0 when they space themselves).
  final double gap;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    container: true,
    explicitChildNodes: true,
    child: ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (rect) {
        final solid = rect.height <= 0
            ? 0.0
            : ((rect.height - _listFade) / rect.height).clamp(0, 1).toDouble();
        return LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: const [
            AppColor.onPrimary,
            AppColor.onPrimary,
            AppColor.transparent,
          ],
          stops: [0, solid, 1],
        ).createShader(rect);
      },
      child: ListView.separated(
        padding: REdgeInsets.only(bottom: 28),
        itemCount: children.length,
        separatorBuilder: (_, _) => SizedBox(height: gap.h),
        itemBuilder: (_, i) => children[i],
      ),
    ),
  );
}
