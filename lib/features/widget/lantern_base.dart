import 'package:fanousramadan/features/widget/lantern/lantern_base_trapezoid_clipper.dart';
import 'package:fanousramadan/features/widget/lantern/left_lower_side_clipper.dart';
import 'package:fanousramadan/features/widget/lantern/right_lower_side_clipper.dart';
import 'package:flutter/material.dart';

class LanternBase extends StatelessWidget {
  const LanternBase({
    super.key,
    required this.width,
    required this.gradientColors,
  });

  final double width;
  final List<Color> gradientColors;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: width * .45,
      width: width * 1.15,
      child: Stack(
        children: [
          Positioned(
            right: 3,

            child: ClipPath(
              clipper: RightLowerSideClipper(),
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      Color.fromARGB(255, 175, 210, 250),
                      Color.fromARGB(255, 5, 121, 255),
                    ],
                    radius: 4,
                  ),
                ),

                height: width * .45,
                width: width * 1.15 / 5,
              ),
            ),
          ),

          Positioned(
            left: 3,
            child: ClipPath(
              clipper: LeftLowerSideClipper(),
              child: Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      Color.fromARGB(255, 175, 210, 250),
                      Color.fromARGB(255, 5, 121, 255),
                    ],
                    radius: 4,
                  ),
                ),
                height: width * .45,
                width: width * 1.15 / 5,
              ),
            ),
          ),

          Positioned(
            right: width / 15,
            left: width / 15,
            child: SizedBox(
              child: ClipPath(
                clipper: LanternBaseTrapezoidClipper(),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: gradientColors,
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),

                  height: width * .45,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
