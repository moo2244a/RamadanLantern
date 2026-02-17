import 'package:fanousramadan/features/widget/ramadan_lantern.dart';
import 'package:flutter/material.dart';

class AppScreen extends StatefulWidget {
  const AppScreen({super.key});

  @override
  State<AppScreen> createState() => _AppScreenState();
}

class _AppScreenState extends State<AppScreen> {
  double valueWidth = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.remove),
            SizedBox(
              height: 20,
              child: Slider(
                max: 400,
                min: 50,
                value: valueWidth,
                onChanged: (width) {
                  valueWidth = width;
                  setState(() {});
                },
              ),
            ),
            Icon(Icons.add),
            SizedBox(width: 10),
            Text("ENG Mohamed Elsayed Hassen"),
          ],
        ),
      ),
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Column(
                children: [
                  Text(
                    'كل سنة وانتو طيبين ',
                    style: TextStyle(fontSize: 20, fontWeight: .w700),
                  ),
                  Text(
                    "Mohamed Elsayed Hassen",
                    style: TextStyle(fontSize: 20, fontWeight: .w800),
                  ),
                ],
              ),
              Row(
                mainAxisSize: .max,
                children: [
                  Expanded(
                    child: RamadanLantern(
                      width: valueWidth,
                      gradientColors: [
                        Color(0xFF4acffd),
                        Color.fromARGB(255, 89, 164, 255),
                        Color.fromARGB(255, 11, 116, 245),
                      ],
                      colorLight: Color.fromRGBO(234, 237, 241, 1),
                      colorBloc: const Color.fromARGB(255, 78, 140, 255),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
