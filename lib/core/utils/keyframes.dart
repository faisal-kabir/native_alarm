import 'package:flutter/animation.dart';

/// A framer-motion keyframe track at progress [t] (0–1): [values] reached
/// at [times] (evenly spaced when null), [curve] easing each segment, as
/// framer eases every gap between two keyframes.
double keyframes(
  List<double> values,
  double t, {
  List<double>? times,
  Curve curve = Curves.linear,
}) {
  assert(values.length >= 2, 'a track needs two keyframes');
  final at =
      times ??
      [for (var i = 0; i < values.length; i++) i / (values.length - 1)];
  if (t <= at.first) return values.first;
  for (var i = 1; i < at.length; i++) {
    if (t <= at[i]) {
      final span = at[i] - at[i - 1];
      final local = span <= 0 ? 1.0 : (t - at[i - 1]) / span;
      final e = curve.transform(local.clamp(0, 1));
      return values[i - 1] + (values[i] - values[i - 1]) * e;
    }
  }
  return values.last;
}
