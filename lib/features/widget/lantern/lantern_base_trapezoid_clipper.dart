import 'package:flutter/material.dart';

class LanternBaseTrapezoidClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final width = size.width;

    final height = size.height;

    path.moveTo((width * 3 / 10) + width / 6, 0);
    path.lineTo(width / 6, 0);
    path.lineTo(0, height);
    path.lineTo(width, height);
    path.lineTo(width - (width / 6), 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<dynamic> oldClipper) {
    return false;
  }
}
