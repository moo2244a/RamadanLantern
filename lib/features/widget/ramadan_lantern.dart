import 'package:fanousramadan/features/widget/lantern_base.dart';
import 'package:fanousramadan/features/widget/lantern_body.dart';
import 'package:fanousramadan/features/widget/lantern_top.dart';
import 'package:flutter/material.dart';

class RamadanLantern extends StatelessWidget {
  const RamadanLantern({
    super.key,
    this.colorIconsNightlight = Colors.orangeAccent,
    required this.width,
    required this.gradientColors,
    required this.colorLight,
    required this.colorBloc,
  });
  final Color colorIconsNightlight;
  final Color colorLight;
  final Color colorBloc;
  final double width;
  final List<Color> gradientColors;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: .center,
      children: [
        Icon(
          Icons.nightlight_round,
          size: width * .5,
          color: colorIconsNightlight,
        ),
        LanternTop(gradientColors: gradientColors, width: width),

        LanternBody(
          width: width,
          colorBloc: colorBloc,
          gradientColors: gradientColors,
        ),
        LanternBase(width: width, gradientColors: gradientColors),
      ],
    );
  }
}
