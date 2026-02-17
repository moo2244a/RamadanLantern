import 'package:flutter/material.dart';

class InvertedShapeClipper extends CustomClipper<Path> {
  InvertedShapeClipper({required this.pathShape});
  final CustomClipper<Path>? pathShape;
  @override
  Path getClip(Size size) {
    final width = size.width;
    final height = size.height;
    final pathFull = Path()..addRect(Rect.fromLTWH(0, 0, width, height));
    final inverted = Path.combine(
      PathOperation.difference,
      pathFull,
      pathShape!.getClip(size),
    );
    return inverted;
  }

  @override
  bool shouldReclip(covariant CustomClipper<dynamic> oldClipper) {
    return false;
  }
}
