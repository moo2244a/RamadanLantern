import 'package:flutter/material.dart';

class LanternTopPyramidPainter extends CustomPainter {
  final Color color;

  final double strokeWidth;

  final double cornerRadius;
  LanternTopPyramidPainter({
    required this.color,

    this.strokeWidth = 11,
    this.cornerRadius = 4,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final top = Offset(size.width / 2, 0);
    final left = Offset(0, size.height);
    final carve1 = Offset(size.width / 8, size.height * .95);
    final carve2 = Offset(7 * size.width / 8, size.height * .95);
    final right = Offset(size.width, size.height);

    canvas.drawLine(
      top,
      left,
      Paint()
        ..color = color
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke,
    );

    canvas.drawLine(
      left,
      carve1,
      Paint()
        ..color = color
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke,
    );

    canvas.drawLine(
      carve1,
      carve2,
      Paint()
        ..color = color
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke,
    );
    canvas.drawLine(
      carve2,
      right,
      Paint()
        ..color = color
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke,
    );
    canvas.drawLine(
      right,
      top,
      Paint()
        ..color = color
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke,
    );

    final cornerPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawCircle(top, cornerRadius, cornerPaint);
    canvas.drawCircle(left, cornerRadius, cornerPaint);
    canvas.drawCircle(right, cornerRadius, cornerPaint);
  }

  @override
  bool shouldRepaint(covariant LanternTopPyramidPainter oldDelegate) {
    return true;
  }
}
