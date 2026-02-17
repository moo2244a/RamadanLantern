import 'package:flutter/material.dart';

class FrameTriangleSmallClipper extends CustomPainter {
  final Color leftColor;
  final Color rightColor;
  final Color bottomColor;

  final double strokeWidth;

  final double cornerRadius;
  FrameTriangleSmallClipper({
    required this.leftColor,
    required this.rightColor,
    required this.bottomColor,
    this.strokeWidth = 6,
    this.cornerRadius = 4,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final top = Offset(size.width / 2, 0);
    final left = Offset(0, size.height);

    final right = Offset(size.width, size.height);

    canvas.drawLine(
      top,
      left,
      Paint()
        ..color = leftColor
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke,
    );

    canvas.drawLine(
      top,
      right,
      Paint()
        ..color = rightColor
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke,
    );

    canvas.drawLine(
      left,
      right,
      Paint()
        ..color = bottomColor
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke,
    );

    final cornerPaint = Paint()
      ..color = bottomColor
      ..style = PaintingStyle.fill;

    canvas.drawCircle(top, cornerRadius, cornerPaint);
    canvas.drawCircle(left, cornerRadius, cornerPaint);
    canvas.drawCircle(right, cornerRadius, cornerPaint);
  }

  @override
  bool shouldRepaint(covariant FrameTriangleSmallClipper oldDelegate) {
    return true;
  }
}
