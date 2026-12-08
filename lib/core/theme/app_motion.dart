import 'package:flutter/widgets.dart';

/// The motion shared across screens: the prototype's eases (CSS and
/// framer-motion), its press feedback and its default spring. A duration or
/// curve only one widget uses stays in that widget.
abstract final class AppMotion {
  /// `--ease-out` and framer `[0.22, 1, 0.36, 1]`: the house ease.
  static const easeOut = Cubic(0.22, 1, 0.36, 1);

  /// framer `'easeInOut'`, and framer's ease when a transition gives only a
  /// duration.
  static const framerEaseInOut = Cubic(0.42, 0, 0.58, 1);

  /// framer `'easeOut'`.
  static const framerEaseOut = Cubic(0, 0, 0.58, 1);

  /// framer's default tween ease (opacity and colours with no transition).
  static const framerDefaultEase = Cubic(0.25, 0.1, 0.35, 1);

  /// CSS `ease`.
  static const cssEase = Cubic(0.25, 0.1, 0.25, 1);

  /// framer's default spring for scale with no transition (550 / 30).
  static const framerDefaultScale = SpringDescription(
    mass: 1,
    stiffness: 550,
    damping: 30,
  );

  /// A button pressed: it shrinks to [pressScale] over [press].
  static const press = Duration(milliseconds: 220);
  static const pressCurve = Cubic(0.2, 0.8, 0.2, 1);
  static const pressScale = 0.965;

  /// A button's colour changing (enabled, disabled): 0.28 s.
  static const colorChange = Duration(milliseconds: 280);

  /// 0.2 s: a dimmer fading; a select mark filling.
  static const fade = Duration(milliseconds: 200);

  /// [full], or nothing at all while the system asks for reduced motion.
  static Duration resolve(BuildContext context, Duration full) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : full;
}
