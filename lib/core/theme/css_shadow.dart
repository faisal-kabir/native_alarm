import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// A CSS `box-shadow: x y blur spread color`, converted exactly.
///
/// CSS blur is twice the Gaussian sigma; Flutter's `blurRadius` maps to
/// sigma as `0.57735 * r + 0.5`. Passing CSS numbers straight into
/// [BoxShadow] makes every shadow about 30% too soft.
BoxShadow cssShadow(
  Color color, {
  double x = 0,
  double y = 0,
  double blur = 0,
  double spread = 0,
}) {
  final sigma = blur / 2;
  final radius = sigma <= 0.5 ? 0.0 : (sigma - 0.5) / 0.57735;
  return BoxShadow(
    color: color,
    offset: Offset(x, y),
    blurRadius: radius,
    spreadRadius: spread,
  );
}

/// A CSS `text-shadow: x y blur color`, converted the same way.
Shadow cssTextShadow(
  Color color, {
  double x = 0,
  double y = 0,
  double blur = 0,
}) {
  final sigma = blur / 2;
  return Shadow(
    color: color,
    offset: Offset(x, y),
    blurRadius: sigma <= 0.5 ? 0.0 : (sigma - 0.5) / 0.57735,
  );
}

/// A CSS `box-shadow: inset x y blur spread color`, which Flutter's
/// [BoxShadow] cannot draw. Painted by `paintInsetShadows`.
@immutable
final class CssInsetShadow {
  const CssInsetShadow(
    this.color, {
    this.x = 0,
    this.y = 0,
    this.blur = 0,
    this.spread = 0,
  });

  final Color color;
  final double x;
  final double y;
  final double blur;
  final double spread;

  /// The Gaussian sigma: CSS blur is twice it.
  double get sigma => blur / 2;
}

/// Paints CSS inset [shadows] inside [shape] (the last listed first, as CSS
/// stacks them): everything outside the shape, moved by (x, y) and shrunk by
/// the spread, blurred, and seen only inside the shape.
void paintInsetShadows(
  Canvas canvas,
  RRect shape,
  List<CssInsetShadow> shadows,
) {
  for (final s in shadows.reversed) {
    final hole = shape.shift(Offset(s.x, s.y)).deflate(s.spread);
    final reach = s.blur * 2 + s.x.abs() + s.y.abs() + s.spread.abs() + 4;
    final path = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(shape.outerRect.inflate(reach))
      ..addRRect(hole);
    final paint = Paint()..color = s.color;
    if (s.sigma > 0) {
      paint.maskFilter = MaskFilter.blur(BlurStyle.normal, s.sigma);
    }
    canvas
      ..save()
      ..clipRRect(shape)
      ..drawPath(path, paint)
      ..restore();
  }
}
