import 'package:eala/core/theme/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eala/core/theme/dimension.dart';
import 'package:eala/core/theme/app_color.dart';
import 'package:eala/gen/assets.gen.dart';
import 'package:eala/main.dart';
import 'package:eala/core/theme/css_shadow.dart';
import 'package:eala/features/onboarding/presentation/widgets/bloom.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

const _screenBottom = 30.0;
const _screenSide = 20.0;
const _screenTop = 54.0;
const _titleLine = 37 / 32;
const _srcLine = 18 / 13;
const _numLine = 0.95;
const _cardRadius = 20.0;
const _badgeSize = 52.0;
const _appIconCorner = 0.225;

/// fresh.css `.x-s`: one onboarding screen. Black, padded 54 / 20 / 30, a
/// column of [children] that scrolls if it must; a [OnboardingCta] last sits at
/// the foot (`margin-top: auto`), or straight under the rest when they
/// overflow. The [bloom], if any, sits behind and scrolls with it.
///
/// Laid out in one pass (body, then foot), never by intrinsic height, so
/// any child (wheels, `LayoutBuilder`s, inline widgets) may sit in it.
///
/// With [scrolls] false the column fills the screen exactly, for a screen
/// whose list scrolls inside it (Voice, Soundtrack: an [Expanded] child).
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({
    required this.children,
    this.bloom,
    this.bottom = _screenBottom,
    this.scrolls = true,
    super.key,
  });

  final List<Widget> children;
  final Bloom? bloom;

  /// The foot's padding (You're normal sets 44).
  final double bottom;
  final bool scrolls;

  EdgeInsets get _padding =>
      REdgeInsets.fromLTRB(_screenSide, _screenTop, _screenSide, bottom);

  @override
  Widget build(BuildContext context) {
    // The bloom is onboarding's alone.
    final bloom = OnboardingInApp.of(context) ? null : this.bloom;
    if (!scrolls) {
      return ColoredBox(
        color: AppColor.onPrimary,
        child: Stack(
          children: [
            ?bloom,
            Positioned.fill(
              child: Padding(
                padding: _padding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              ),
            ),
          ],
        ),
      );
    }
    final foot = children.isNotEmpty && children.last is OnboardingCta
        ? children.last
        : null;
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: foot == null
          ? children
          : children.sublist(0, children.length - 1),
    );
    return ColoredBox(
      color: AppColor.onPrimary,
      child: LayoutBuilder(
        builder: (context, box) => SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Stack(
            children: [
              ?bloom,
              Padding(
                padding: _padding,
                child: _FootColumn(
                  minHeight: box.maxHeight - _padding.vertical,
                  body: body,
                  foot: foot,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// fresh `InApp`: onboarding's screens reused inside the app (Create Goal) show no
/// bloom, badge or kicker over their titles.
class OnboardingInApp extends InheritedWidget {
  const OnboardingInApp({required super.child, super.key});

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<OnboardingInApp>() != null;

  @override
  bool updateShouldNotify(OnboardingInApp oldWidget) => false;
}

enum _FootSlot { body, foot }

/// [body] at the top and [foot] at the bottom of at least [minHeight];
/// taller when the two need more.
class _FootColumn
    extends SlottedMultiChildRenderObjectWidget<_FootSlot, RenderBox> {
  const _FootColumn({required this.minHeight, required this.body, this.foot});

  final double minHeight;
  final Widget body;
  final Widget? foot;

  @override
  Iterable<_FootSlot> get slots => _FootSlot.values;

  @override
  Widget? childForSlot(_FootSlot slot) => switch (slot) {
    _FootSlot.body => body,
    _FootSlot.foot => foot,
  };

  @override
  _RenderFootColumn createRenderObject(BuildContext context) =>
      _RenderFootColumn(minHeight);

  @override
  void updateRenderObject(BuildContext context, _RenderFootColumn r) =>
      r.minHeight = minHeight;
}

class _RenderFootColumn extends RenderBox
    with SlottedContainerRenderObjectMixin<_FootSlot, RenderBox> {
  _RenderFootColumn(this._minHeight);

  double _minHeight;
  double get minHeight => _minHeight;
  set minHeight(double v) {
    if (v == _minHeight) return;
    _minHeight = v;
    markNeedsLayout();
  }

  RenderBox? get _body => childForSlot(_FootSlot.body);
  RenderBox? get _foot => childForSlot(_FootSlot.foot);

  @override
  void performLayout() {
    final width = constraints.maxWidth;
    final inner = BoxConstraints.tightFor(width: width);
    final body = _body;
    final foot = _foot;
    body?.layout(inner, parentUsesSize: true);
    foot?.layout(inner, parentUsesSize: true);
    final bodyHeight = body?.size.height ?? 0;
    final footHeight = foot?.size.height ?? 0;
    final height = constraints.constrainHeight(
      bodyHeight + footHeight > _minHeight
          ? bodyHeight + footHeight
          : _minHeight,
    );
    size = Size(width, height);
    if (body != null) (body.parentData! as BoxParentData).offset = Offset.zero;
    if (foot != null) {
      (foot.parentData! as BoxParentData).offset = Offset(
        0,
        height - footHeight,
      );
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    for (final child in children) {
      context.paintChild(
        child,
        offset + (child.parentData! as BoxParentData).offset,
      );
    }
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    for (final child in children) {
      final offset = (child.parentData! as BoxParentData).offset;
      final hit = result.addWithPaintOffset(
        offset: offset,
        position: position,
        hitTest: (result, p) => child.hitTest(result, position: p),
      );
      if (hit) return true;
    }
    return false;
  }
}

/// fresh.css `.x-cta`: the screen's actions, pushed to its foot, 2 pt
/// apart. The last child of a [OnboardingScreen].
class OnboardingCta extends StatelessWidget {
  const OnboardingCta({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 2.h,
    children: children,
  );
}

/// fresh.css `.x-kick`: the small line over a title (15 / 500, white, with
/// a soft shadow), [top] below what precedes it.
class StepKicker extends StatelessWidget {
  const StepKicker(this.text, {this.top = 12, super.key});

  final String text;
  final double top;

  @override
  Widget build(BuildContext context) {
    if (OnboardingInApp.of(context)) return const SizedBox.shrink();
    return Padding(
      padding: REdgeInsets.only(top: top),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: appTheme(context).textTheme.bodyMedium!
            .copyWith(
              fontSize: 15.spMin,
              fontWeight: Dimension.textMedium,
              color: AppColor.white,
              shadows: [cssTextShadow(AppColor.kickShadow, y: 1, blur: 12)],
            )
            .inter,
      ),
    );
  }
}

/// fresh.css `.x-title`: the screen's question, centred on a 37 pt line,
/// [top] below what precedes it. [parts] alternate plain and accent
/// (`<b>`), starting plain: `['You lose ', 'a week', ' a year.']`.
/// A title from the arb: `*` marks the orange words ("Why do you get up in
/// the *morning?*"), split into [StepTitle]'s parts (odd = orange).
List<String> marked(String text) => text.split('*');

class StepTitle extends StatelessWidget {
  const StepTitle(
    this.parts, {
    this.top = 6,
    this.size = 32,
    this.line = _titleLine,
    this.letterSpacing = -0.8,
    super.key,
  });

  final List<String> parts;
  final double top;
  final double size;

  /// The line height as a multiple of [size].
  final double line;
  final double letterSpacing;

  @override
  Widget build(BuildContext context) {
    final style = appTheme(context).textTheme.bodyMedium!
        .copyWith(
          fontSize: (size).spMin,
          fontWeight: Dimension.textMedium,
          letterSpacing: letterSpacing,
          height: line,
          color: AppColor.white,
        )
        .inter;
    return Padding(
      padding: REdgeInsets.only(top: top),
      child: Semantics(
        header: true,
        child: Text.rich(
          TextSpan(
            children: [
              for (final (i, part) in parts.indexed)
                TextSpan(
                  text: part,
                  style: i.isOdd
                      ? style.copyWith(color: AppColor.primary)
                      : null,
                ),
            ],
          ),
          textAlign: TextAlign.center,
          style: style,
        ),
      ),
    );
  }
}

/// fresh.css `.x-sub`: the line under a title (15 on 21, grey), [top] below
/// it. [size] 16 for the Hook.
class StepSub extends StatelessWidget {
  const StepSub(
    this.text, {
    this.top = 8,
    this.bottom = 0,
    this.size = 15,
    this.color,
    super.key,
  });

  final String text;
  final double top;
  final double bottom;
  final double size;

  /// Grey unless given (You're normal's is white).
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.only(top: top, bottom: bottom),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: appTheme(context).textTheme.bodyMedium!
            .copyWith(
              fontSize: (size).spMin,
              fontWeight: Dimension.textRegular,
              height: 21 / size,
              color: color ?? AppColor.textGrey,
            )
            .inter,
      ),
    );
  }
}

/// fresh.css `.x-src`: a source or footnote (13 on 18, grey, centred).
class StepSource extends StatelessWidget {
  const StepSource(this.text, {this.top = 0, this.bottom = 0, super.key});

  final String text;
  final double top;
  final double bottom;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.only(top: top, bottom: bottom),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: appTheme(context).textTheme.bodyMedium!
            .copyWith(
              fontSize: 13.spMin,
              fontWeight: Dimension.textRegular,
              height: _srcLine,
              color: AppColor.textGrey,
            )
            .inter,
      ),
    );
  }
}

/// fresh.css `.x-lbl`: 13, grey.
TextStyle statLabel(BuildContext context) => appTheme(context)
    .textTheme
    .bodyMedium!
    .copyWith(
      fontSize: 13.spMin,
      fontWeight: Dimension.textRegular,
      color: AppColor.textGrey,
    )
    .inter;

/// fresh.css `.x-num`: a big figure (600, tabular, on a 0.95 line).
TextStyle statNum(
  BuildContext context,
  double size, {
  double letterSpacing = -3,
  Color? color,
}) => appTheme(context).textTheme.bodyMedium!
    .copyWith(
      fontSize: (size).spMin,
      fontWeight: Dimension.textSemiBold,
      letterSpacing: letterSpacing,
      height: _numLine,
      fontFeatures: const [FontFeature.tabularFigures()],
      color: color,
    )
    .inter;

/// The unit after an `.x-num` figure ("h", "days", "%"): smaller, grey,
/// untracked, still 600 on the figure's 0.95 line.
TextSpan statUnit(BuildContext context, String text, double size) => TextSpan(
  text: text,
  style: appTheme(context).textTheme.bodyMedium!
      .copyWith(
        fontSize: (size).spMin,
        fontWeight: Dimension.textSemiBold,
        height: _numLine,
        fontFeatures: const [FontFeature.tabularFigures()],
        color: AppColor.textGrey,
      )
      .inter,
);

/// fresh.css `.x-card`: a near-black card with a 1 pt edge, [radius] round
/// (20).
class OnboardingCard extends StatelessWidget {
  const OnboardingCard({
    required this.child,
    this.padding = EdgeInsets.zero,
    this.radius = _cardRadius,
    super.key,
  });

  final Widget child;
  final EdgeInsets padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColor.cardDeep,
        border: Border.all(color: AppColor.cardEdge),
        borderRadius: BorderRadius.all(Radius.circular(radius)),
      ),
      // The border takes its 1 pt inside the padding, as border-box does.
      child: Padding(padding: padding + REdgeInsets.all(1), child: child),
    );
  }
}

/// fresh.css `.x-badge`: a white disc over a question, holding a glyph.
class StepBadge extends StatelessWidget {
  const StepBadge({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox.square(
        dimension: _badgeSize.r,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColor.white,
            shape: BoxShape.circle,
          ),
          child: Center(child: child),
        ),
      ),
    );
  }
}

/// fresh.css `.x-appicon`: Eala's icon, the one brand mark, with iOS's
/// corner, a warm glow and a hairline rim. Read as "Eala".
class AppIconTile extends StatelessWidget {
  const AppIconTile({required this.size, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(size * _appIconCorner);
    return Center(
      child: Semantics(
        image: true,
        label: appLanguage(context).onboarding_notify_app,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: radius,
            boxShadow: [
              cssShadow(AppColor.appIconGlow, y: 10, blur: 30),
              cssShadow(AppColor.appIconRim, spread: 0.5),
            ],
          ),
          child: ClipRRect(
            borderRadius: radius,
            child: Assets.brand.appIcon.image(
              width: size,
              height: size,
              excludeFromSemantics: true,
            ),
          ),
        ),
      ),
    );
  }
}
