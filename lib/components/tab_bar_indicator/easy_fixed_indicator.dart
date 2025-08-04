import 'package:flutter/material.dart';

///
/// 固定宽度，带渐变
///

class EasyFixedIndicator extends Decoration {
  final Color? color;
  final Gradient? gradient;
  final double width;
  final double height;
  final BorderRadius borderRadius;

  const EasyFixedIndicator({
    this.color,
    this.gradient,
    this.width = 18.0,
    this.height = 3.0,
    this.borderRadius = BorderRadius.zero, // 默认无圆角
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _Painter(color, gradient, width, height, borderRadius);
  }
}

class _Painter extends BoxPainter {
  final Color? color;
  final Gradient? gradient;
  final double width;
  final double height;
  final BorderRadius borderRadius;

  _Painter(
      this.color, this.gradient, this.width, this.height, this.borderRadius);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final Rect rect = Offset(
          offset.dx + (configuration.size!.width - width) / 2,
          configuration.size!.height - height, // 调整高度的位置
        ) &
        Size(width, height); // 使用自定义高度和宽度

    final Paint paint = Paint();

    if (gradient != null) {
      // 如果设置了渐变，使用渐变
      paint.shader = gradient!.createShader(rect);
    } else if (color != null) {
      // 否则使用单一颜色
      paint.color = color!;
    } else {
      paint.color = Colors.black;
    }

    final RRect rRect = RRect.fromRectAndCorners(
      rect,
      topLeft: borderRadius.topLeft,
      topRight: borderRadius.topRight,
      bottomLeft: borderRadius.bottomLeft,
      bottomRight: borderRadius.bottomRight,
    );

    canvas.drawRRect(rRect, paint);
  }
}
