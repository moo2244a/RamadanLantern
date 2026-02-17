import 'package:flutter/material.dart';

class LanternBodyClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final width = size.width;
    final height = size.height;

    path.moveTo(width / 5, height / 5);
    path.lineTo(4 * width / 5, height / 5);
    path.lineTo(4 * width / 5, 4 * height / 5);

    path.lineTo(width / 5, 4 * height / 5);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<dynamic> oldClipper) {
    return false;
  }
}
