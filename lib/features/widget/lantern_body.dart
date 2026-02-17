import 'package:fanousramadan/features/widget/lantern/inner_top_trapezoid_clipper.dart';
import 'package:fanousramadan/features/widget/lantern/inverted_shape_clipper.dart';
import 'package:fanousramadan/features/widget/lantern/lantern_body_clipper.dart';
import 'package:fanousramadan/features/widget/lantern/left_upper_side_clipper.dart';
import 'package:fanousramadan/features/widget/lantern/right_upper_side_clipper.dart';
import 'package:fanousramadan/features/widget/lantern/top_step_trapezoid_clipper.dart';
import 'package:flutter/material.dart';

class LanternBody extends StatelessWidget {
  const LanternBody({
    super.key,
    required this.width,
    required this.colorBloc,
    required this.gradientColors,
  });

  final double width;
  final Color colorBloc;
  final List<Color> gradientColors;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width * 1.15,
      height: width + width * .15,
      child: Stack(
        children: [
          Positioned(
            top: width * .2,
            right: width * .075,
            child: ClipPath(
              clipper: RightUpperSideClipper(),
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

                height: width * .95,
                width: width * 1.15 / 5,
              ),
            ),
          ),
          Positioned(
            top: width * .2,
            left: width * .075,
            child: ClipPath(
              clipper: LeftUpperSideClipper(),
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

                height: width * .95,
                width: width * 1.15 / 5,
              ),
            ),
          ),
          Positioned(
            right: 0,
            left: 0,
            top: width * .2,
            child: Column(
              children: [
                ClipPath(
                  clipper: InvertedShapeClipper(
                    pathShape: LanternBodyClipper(),
                  ),
                  child: Container(
                    height: width * .95,
                    width: width * .70,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.transparent.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 20,
                        ),
                      ],

                      color: colorBloc,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: width / 2.5,
            left: width / 2.5,
            top: width * .5,
            child: SizedBox(
              child: Image.asset(
                width: width,
                height: width * .2,
                "assets/images/eraasoft.png",
                fit: .fill,
              ),
            ),
          ),
          Positioned(
            right: 0,
            left: 0,
            top: width * .132,
            child: ClipPath(
              clipper: InnerTopTrapezoidClipper(),
              child: Container(
                decoration: BoxDecoration(color: Color(0xff03349b)),

                height: width * .1,
                width: width * 1.15,
              ),
            ),
          ),
          Positioned(
            top: width * .2 + width * .95 / 4,
            left: 0,
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(225, 245, 238, 238),
                    spreadRadius: 4,
                    blurRadius: 40,
                  ),
                ],
              ),
              height: width * .5,
              width: width * .5,
              child: Image.asset("assets/images/logo-eraasoft.png", fit: .fill),
            ),
          ),
          Positioned(
            right: 0,
            left: 0,
            child: ClipPath(
              clipper: TopStepTrapezoidClipper(),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: gradientColors,
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),

                height: width * .2,
                width: width * 1.15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
