import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../gen/assets.gen.dart';
import '../../main.dart';
import '../theme/app_color.dart';
import '../theme/app_motion.dart';
import '../theme/app_theme.dart';
import '../theme/css_shadow.dart';
import '../theme/dimension.dart';
import 'app_svg_icon.dart';

/// One tab of [AppTabBar].
class AppTabItem {
  const AppTabItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;

  /// Outline icon of an unselected tab.
  final SvgGenImage icon;

  /// Solid icon of the selected tab.
  final SvgGenImage activeIcon;
}

/// The floating glass dock: a pill of frosted glass above the screen's foot, over a
/// light fade, with a brighter lens that springs to the chosen tab. A pressed tab
/// shrinks, and the chosen tab's icon bounces once.
///
/// Place it at the bottom of the screen's [Stack]; only the bar takes touches.
class AppTabBar extends StatefulWidget {
  const AppTabBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<AppTabItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  State<AppTabBar> createState() => _AppTabBarState();
}

class _AppTabBarState extends State<AppTabBar>
    with SingleTickerProviderStateMixin {
  static const _lensSpring = SpringDescription(
    mass: 0.9,
    stiffness: 380,
    damping: 30,
  );

  // Where the lens is, in tabs (0 = the first).
  late final AnimationController _lens = AnimationController.unbounded(
    vsync: this,
    value: widget.selectedIndex.toDouble(),
  );

  @override
  void didUpdateWidget(AppTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex == widget.selectedIndex) return;
    final to = widget.selectedIndex.toDouble();
    if (MediaQuery.disableAnimationsOf(context)) {
      _lens.value = to;
      return;
    }
    _lens.animateWith(
      SpringSimulation(_lensSpring, _lens.value, to, _lens.velocity),
    );
  }

  @override
  void dispose() {
    _lens.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = 16.h;
    final height = 70.h;
    // The dock sits over iOS's home indicator strip, but above Android's own
    // navigation bar.
    final system = defaultTargetPlatform == TargetPlatform.android
        ? MediaQuery.viewPaddingOf(context).bottom
        : 0.0;
    return SizedBox(
      height: bottom + height + 40.h + system,
      child: Stack(
        children: [
          const Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColor.transparent,
                      AppColor.dockFadeMid,
                      AppColor.dockFadeBottom,
                    ],
                    stops: [0, 0.6, 1],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 24.w,
            right: 24.w,
            bottom: bottom + system,
            height: height,
            child: _Bar(
              lens: _lens,
              items: widget.items,
              selectedIndex: widget.selectedIndex,
              onSelected: (index) {
                HapticFeedback.lightImpact().ignore();
                widget.onSelected(index);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({
    required this.lens,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  final Animation<double> lens;
  final List<AppTabItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  // CSS `saturate(190%) brightness(1.08)` as one colour matrix.
  static const _saturation = 1.9;
  static const _brightness = 1.08;
  static const _vivid = ColorFilter.matrix([
    (0.213 + 0.787 * _saturation) * _brightness,
    (0.715 - 0.715 * _saturation) * _brightness,
    (0.072 - 0.072 * _saturation) * _brightness,
    0,
    0,
    (0.213 - 0.213 * _saturation) * _brightness,
    (0.715 + 0.285 * _saturation) * _brightness,
    (0.072 - 0.072 * _saturation) * _brightness,
    0,
    0,
    (0.213 - 0.213 * _saturation) * _brightness,
    (0.715 - 0.715 * _saturation) * _brightness,
    (0.072 + 0.928 * _saturation) * _brightness,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
  ]);

  @override
  Widget build(BuildContext context) {
    // Room between the bar's edge and its first and last tab, and the lens's own
    // gap inside its tab.
    final edge = 6.w;
    final lensX = 2.w;
    final lensY = 6.h;
    return LayoutBuilder(
      builder: (context, box) {
        final tabWidth = (box.maxWidth - edge * 2) / items.length;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            const Positioned.fill(
              child: CustomPaint(painter: _DropShadowPainter()),
            ),
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(box.maxHeight / 2),
                child: BackdropFilter(
                  filter: ui.ImageFilter.compose(
                    outer: _vivid,
                    inner: ui.ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                  ),
                  child: const CustomPaint(painter: _GlassPainter()),
                ),
              ),
            ),
            // Behind the icons and words.
            AnimatedBuilder(
              animation: lens,
              builder: (context, child) => Positioned(
                left: edge + lens.value * tabWidth + lensX,
                width: tabWidth - lensX * 2,
                top: lensY,
                bottom: lensY,
                child: child!,
              ),
              child: const IgnorePointer(
                child: RepaintBoundary(
                  child: CustomPaint(painter: _LensPainter()),
                ),
              ),
            ),
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: edge),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < items.length; i++)
                      Expanded(
                        child: _Tab(
                          item: items[i],
                          selected: i == selectedIndex,
                          onTap: () => onSelected(i),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

RRect _pill(Size size) => RRect.fromRectAndRadius(
  Offset.zero & size,
  Radius.circular(size.height / 2),
);

/// Outer shadows drawn only outside [shape], as CSS draws them, so the translucent
/// glass inside stays clear.
void _paintDrop(Canvas canvas, RRect shape, List<BoxShadow> shadows) {
  canvas
    ..save()
    ..clipPath(
      Path()
        ..fillType = PathFillType.evenOdd
        ..addRect(shape.outerRect.inflate(80))
        ..addRRect(shape),
    );
  for (final s in shadows.reversed) {
    canvas.drawRRect(shape.shift(s.offset), s.toPaint());
  }
  canvas.restore();
}

Paint _verticalFill(Rect rect, Color top, Color bottom) => Paint()
  ..shader = ui.Gradient.linear(rect.topCenter, rect.bottomCenter, [
    top,
    bottom,
  ]);

class _DropShadowPainter extends CustomPainter {
  const _DropShadowPainter();

  @override
  void paint(Canvas canvas, Size size) => _paintDrop(canvas, _pill(size), [
    cssShadow(AppColor.dockDrop, y: 10, blur: 30),
    cssShadow(AppColor.dockDropNear, y: 2, blur: 6),
  ]);

  @override
  bool shouldRepaint(_DropShadowPainter oldDelegate) => false;
}

class _GlassPainter extends CustomPainter {
  const _GlassPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final shape = _pill(size);
    final rect = Offset.zero & size;
    canvas
      ..drawRRect(shape, Paint()..color = AppColor.dockGlass)
      ..drawRRect(
        shape,
        _verticalFill(rect, AppColor.dockSheenTop, AppColor.dockSheenBottom),
      );
    paintInsetShadows(canvas, shape, const [
      CssInsetShadow(AppColor.dockRim, spread: 0.5),
      CssInsetShadow(AppColor.dockRimTop, y: 1, blur: 0.5),
      CssInsetShadow(AppColor.dockRimBottom, y: -1, blur: 0.5),
      CssInsetShadow(AppColor.dockGlow, blur: 18),
    ]);
    // The light caught by the rim: a 0.75 pt edge, CSS `linear-gradient(170deg)`.
    const angle = 170 * math.pi / 180;
    final along = Offset(math.sin(angle), -math.cos(angle));
    final half =
        (size.width * math.sin(angle).abs() +
            size.height * math.cos(angle).abs()) /
        2;
    canvas.drawDRRect(
      shape,
      shape.deflate(0.75),
      Paint()
        ..shader = ui.Gradient.linear(
          rect.center - along * half,
          rect.center + along * half,
          const [
            AppColor.dockEdgeLit,
            AppColor.dockRimBottom,
            AppColor.dockEdgeOff,
            AppColor.dockRim,
          ],
          const [0, 0.38, 0.6, 1],
        ),
    );
  }

  @override
  bool shouldRepaint(_GlassPainter oldDelegate) => false;
}

class _LensPainter extends CustomPainter {
  const _LensPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final shape = _pill(size);
    _paintDrop(canvas, shape, [cssShadow(AppColor.lensDrop, y: 2, blur: 8)]);
    canvas.drawRRect(
      shape,
      _verticalFill(Offset.zero & size, AppColor.lensTop, AppColor.lensBottom),
    );
    paintInsetShadows(canvas, shape, const [
      CssInsetShadow(AppColor.lensRimTop, y: 0.5),
      CssInsetShadow(AppColor.dockRimBottom, y: -0.5),
      CssInsetShadow(AppColor.lensRim, spread: 0.5),
    ]);
  }

  @override
  bool shouldRepaint(_LensPainter oldDelegate) => false;
}

class _Tab extends StatefulWidget {
  const _Tab({required this.item, required this.selected, required this.onTap});

  final AppTabItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_Tab> createState() => _TabState();
}

class _TabState extends State<_Tab> with TickerProviderStateMixin {
  static const _pressSpring = SpringDescription(
    mass: 1,
    stiffness: 500,
    damping: 30,
  );

  // The chosen icon's bounce: 1 → 0.82 → 1.12 → 1.
  static final _bounceScale = TweenSequence<double>([
    for (final (from, to, weight) in const [
      (1.0, 0.82, 30.0),
      (0.82, 1.12, 35.0),
      (1.12, 1.0, 35.0),
    ])
      TweenSequenceItem(
        tween: Tween(
          begin: from,
          end: to,
        ).chain(CurveTween(curve: AppMotion.framerEaseOut)),
        weight: weight,
      ),
  ]);

  late final AnimationController _press = AnimationController.unbounded(
    vsync: this,
    value: 1,
  );
  late final AnimationController _bounce = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 450),
    value: 1,
  );

  @override
  void initState() {
    super.initState();
    // The chosen tab also bounces when the dock first appears.
    if (widget.selected) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _bounceOnce());
    }
  }

  @override
  void didUpdateWidget(_Tab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selected && !oldWidget.selected) _bounceOnce();
  }

  void _bounceOnce() {
    if (!mounted || MediaQuery.disableAnimationsOf(context)) return;
    _bounce.forward(from: 0);
  }

  void _pressTo(double scale) {
    if (MediaQuery.disableAnimationsOf(context)) return;
    _press.animateWith(
      SpringSimulation(_pressSpring, _press.value, scale, _press.velocity),
    );
  }

  @override
  void dispose() {
    _press.dispose();
    _bounce.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selected = widget.selected;
    final labelStyle = appTheme(context).textTheme.labelSmall!
        .copyWith(
          fontSize: 11.spMin,
          fontWeight: Dimension.textSemiBold,
          letterSpacing: 0.05,
          height: 12 / 11,
        )
        .inter;
    return Semantics(
      button: true,
      selected: selected,
      label: widget.item.label,
      excludeSemantics: true,
      onTap: widget.onTap,
      child: Listener(
        onPointerDown: (_) => _pressTo(0.9),
        onPointerUp: (_) => _pressTo(1),
        onPointerCancel: (_) => _pressTo(1),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: ScaleTransition(
            scale: _press,
            child: TweenAnimationBuilder<Color?>(
              tween: ColorTween(
                end: selected ? AppColor.primary : AppColor.white,
              ),
              duration: AppMotion.resolve(
                context,
                const Duration(milliseconds: 250),
              ),
              curve: AppMotion.cssEase,
              builder: (context, ink, _) => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 2.h,
                children: [
                  ScaleTransition(
                    scale: _bounceScale.animate(_bounce),
                    child: AppSvgIcon(
                      selected ? widget.item.activeIcon : widget.item.icon,
                      size: 23.r,
                      color: ink,
                    ),
                  ),
                  Text(
                    widget.item.label,
                    maxLines: 1,
                    softWrap: false,
                    style: labelStyle.copyWith(color: ink),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
