import 'package:flutter/material.dart';

class TopStepTrapezoidClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    final height = size.height * 3.3;
    final width = size.width;
    path.moveTo(width / 5, 0);
    path.lineTo(0, height * .1);
    path.lineTo(0, height * .3);
    path.lineTo(width / 5, height * .2);
    path.lineTo(width * 4 / 5, height * .2);
    path.lineTo(width, height * .3);
    path.lineTo(width, height * .1);
    path.lineTo(width * 4 / 5, 0);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
