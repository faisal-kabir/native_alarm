import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// CSS negative vertical margins: lays [child] out at full height but takes
/// up [top] + [bottom] less in its parent, drawing and taking touches over
/// the overhang. `vertical` sets both.
///
/// Flutter tests a touch against every ancestor's box, CSS does not: to let
/// a child's press area hang outside a row (the slot meter in a heading),
/// give the row the overhang over a padding of the same size, so its box
/// holds the press area while its layout stays the same.
class NegativeMargin extends SingleChildRenderObjectWidget {
  const NegativeMargin({
    required super.child,
    super.key,
    double vertical = 0,
    double? top,
    double? bottom,
  }) : top = top ?? vertical,
       bottom = bottom ?? vertical;

  final double top;
  final double bottom;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      RenderNegativeMargin(top: top, bottom: bottom);

  @override
  void updateRenderObject(
    BuildContext context,
    RenderNegativeMargin renderObject,
  ) {
    renderObject
      ..top = top
      ..bottom = bottom;
  }
}

/// The render box behind [NegativeMargin].
final class RenderNegativeMargin extends RenderProxyBox {
  RenderNegativeMargin({required this._top, required this._bottom});

  double _top;
  double get top => _top;
  set top(double value) {
    if (value == _top) return;
    _top = value;
    markNeedsLayout();
  }

  double _bottom;
  double get bottom => _bottom;
  set bottom(double value) {
    if (value == _bottom) return;
    _bottom = value;
    markNeedsLayout();
  }

  Offset get _shift => Offset(0, -_top);

  @override
  void performLayout() {
    final child = this.child;
    if (child == null) {
      size = constraints.smallest;
      return;
    }
    child.layout(
      constraints.copyWith(minHeight: 0, maxHeight: double.infinity),
      parentUsesSize: true,
    );
    size = constraints.constrain(
      Size(child.size.width, child.size.height - _top - _bottom),
    );
  }

  @override
  Rect get paintBounds => _shift & (child?.size ?? size);

  @override
  void paint(PaintingContext context, Offset offset) {
    final child = this.child;
    if (child != null) context.paintChild(child, offset + _shift);
  }

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (!paintBounds.contains(position)) return false;
    if (hitTestChildren(result, position: position)) {
      result.add(BoxHitTestEntry(this, position));
      return true;
    }
    return false;
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    final child = this.child;
    if (child == null) return false;
    return result.addWithPaintOffset(
      offset: _shift,
      position: position,
      hitTest: (result, transformed) =>
          child.hitTest(result, position: transformed),
    );
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    transform.translateByDouble(0, -_top, 0, 1);
  }
}
