import 'package:flutter/widgets.dart';

/// The square-cell grids on Your year and You're normal (CSS grid,
/// `repeat(n, minmax(0,1fr))`, square cells): [count] cells in [columns],
/// [gap] apart, the first or last ones [lit]. As tall as its width makes
/// it, so it can stand in a column that is measured first.
class DotGrid extends LeafRenderObjectWidget {
  const DotGrid({
    required this.count,
    required this.columns,
    required this.gap,
    required this.radius,
    required this.isLit,
    required this.lit,
    required this.unlit,
    super.key,
  });

  final int count;
  final int columns;
  final double gap;

  /// The cell's corner; null draws circles.
  final double? radius;

  /// Whether cell i (row by row) is lit.
  final bool Function(int i) isLit;
  final Color lit;
  final Color unlit;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderDotGrid(this);

  @override
  void updateRenderObject(BuildContext context, RenderObject renderObject) {
    (renderObject as _RenderDotGrid).grid = this;
  }
}

class _RenderDotGrid extends RenderBox {
  _RenderDotGrid(this._grid);

  DotGrid _grid;
  DotGrid get grid => _grid;
  set grid(DotGrid value) {
    _grid = value;
    markNeedsLayout();
  }

  int get _rows => (_grid.count + _grid.columns - 1) ~/ _grid.columns;

  double _cell(double width) =>
      (width - (_grid.columns - 1) * _grid.gap) / _grid.columns;

  double _heightFor(double width) =>
      _rows * _cell(width) + (_rows - 1) * _grid.gap;

  @override
  double computeMinIntrinsicHeight(double width) => _heightFor(width);

  @override
  double computeMaxIntrinsicHeight(double width) => _heightFor(width);

  @override
  Size computeDryLayout(BoxConstraints constraints) => constraints.constrain(
    Size(constraints.maxWidth, _heightFor(constraints.maxWidth)),
  );

  @override
  void performLayout() {
    size = computeDryLayout(constraints);
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final canvas = context.canvas;
    final cell = _cell(size.width);
    final lit = Paint()..color = _grid.lit;
    final unlit = Paint()..color = _grid.unlit;
    for (var i = 0; i < _grid.count; i++) {
      final rect = Rect.fromLTWH(
        offset.dx + (i % _grid.columns) * (cell + _grid.gap),
        offset.dy + (i ~/ _grid.columns) * (cell + _grid.gap),
        cell,
        cell,
      );
      final paint = _grid.isLit(i) ? lit : unlit;
      final radius = _grid.radius;
      if (radius == null) {
        canvas.drawOval(rect, paint);
      } else {
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, Radius.circular(radius)),
          paint,
        );
      }
    }
  }
}
