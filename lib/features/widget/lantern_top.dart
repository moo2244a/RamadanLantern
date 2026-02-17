import 'package:fanousramadan/features/widget/lantern/body_top_pyramid_clipper.dart';
import 'package:fanousramadan/features/widget/lantern/frame_triangle_small_clipper.dart';
import 'package:fanousramadan/features/widget/lantern/lantern_top_painter.dart';
import 'package:fanousramadan/features/widget/lantern/top_center_triangle_clipper.dart.dart';
import 'package:flutter/material.dart';

class LanternTop extends StatelessWidget {
  const LanternTop({
    super.key,
    required this.gradientColors,
    required this.width,
  });

  final List<Color> gradientColors;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipPath(
          clipper: BodyTopPyramidClipper(),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradientColors,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),

            height: width * .60,
            width: width * .95,
          ),
        ),

        Positioned(
          right: width / 4.1,
          left: width / 4.1,
          top: 3,
          bottom: width * .6 * .05 + 2,
          child: CustomPaint(
            size: Size(width * .2, width * .7),
            painter: FrameTriangleSmallClipper(
              strokeWidth: width * .035,
              cornerRadius: width * .015,
              leftColor: const Color.fromARGB(
                255,
                255,
                255,
                255,
              ).withOpacity(.4),

              rightColor: Color(0xff0350c9),
              bottomColor: Color(0xff0350c9),
            ),
            child: ClipPath(
              clipper: TopCenterTriangleClipper(),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: gradientColors,
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),

                height: width * .50,
                width: width * .7,
              ),
            ),
          ),
        ),
        Positioned(
          right: 0,
          left: 0,
          top: 0,
          child: CustomPaint(
            size: Size(width * .95, width * .6),
            painter: LanternTopPyramidPainter(
              strokeWidth: width * .025,
              cornerRadius: width * .01,

              color: Color(0xff0350c9),
            ),
          ),
        ),
      ],
    );
  }
}
