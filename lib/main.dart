import 'package:flutter/material.dart';
import 'color_circle.dart';
import 'color_value_changer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ColorMixerPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ColorMixerPage extends StatefulWidget {
  const ColorMixerPage({super.key});

  @override
  State<ColorMixerPage> createState() =>
      _ColorMixerPageState();
}

class _ColorMixerPageState
    extends State<ColorMixerPage> {
  double red = 0;
  double green = 0;
  double blue = 0;

  @override
  Widget build(BuildContext context) {
    Color mixedColor = Color.fromRGBO(
      red.toInt(),
      green.toInt(),
      blue.toInt(),
      1,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('RGB Color Mixer'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 20),

            ColorCircle(color: mixedColor),

            const SizedBox(height: 30),

            ColorValueChanger(
              label: 'Red',
              value: red,
              sliderColor: Colors.red,
              onChanged: (value) {
                setState(() {
                  red = value;
                });
              },
            ),

            ColorValueChanger(
              label: 'Green',
              value: green,
              sliderColor: Colors.green,
              onChanged: (value) {
                setState(() {
                  green = value;
                });
              },
            ),

            ColorValueChanger(
              label: 'Blue',
              value: blue,
              sliderColor: Colors.blue,
              onChanged: (value) {
                setState(() {
                  blue = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}