import 'package:flutter/material.dart';

class RoundedUnderlineTabIndicator extends Decoration {
  final Color color;
  final double width;
  final double height;

  const RoundedUnderlineTabIndicator({
    required this.color,
    this.width = 40.0, // Width of the indicator line
    this.height = 4.0, // Thickness of the line
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _RoundedUnderlinePainter(this, onChanged);
  }
}

class _RoundedUnderlinePainter extends BoxPainter {
  final RoundedUnderlineTabIndicator decoration;

  _RoundedUnderlinePainter(this.decoration, VoidCallback? onChanged)
      : super(onChanged);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final double xCenter =
        offset.dx + (configuration.size!.width - decoration.width) / 2;
    final double yBottom =
        offset.dy + configuration.size!.height - decoration.height / 500;

    final Paint paint = Paint()
      ..color = decoration.color
      ..strokeCap = StrokeCap.round // Rounded edges
      ..strokeWidth = decoration.height;

    // Draw the rounded underline
    canvas.drawLine(
      Offset(xCenter, yBottom),
      Offset(xCenter + decoration.width, yBottom),
      paint,
    );
  }
}