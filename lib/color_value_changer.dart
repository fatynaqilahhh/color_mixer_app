import 'package:flutter/material.dart';

class ColorValueChanger extends StatelessWidget {
  final String label;
  final double value;
  final Color sliderColor;
  final ValueChanged<double> onChanged;

  const ColorValueChanger({
    super.key,
    required this.label,
    required this.value,
    required this.sliderColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '$label: ${value.toInt()}',
          style: const TextStyle(fontSize: 18),
        ),
        Slider(
          value: value,
          min: 0,
          max: 255,
          activeColor: sliderColor,
          onChanged: onChanged,
        ),
      ],
    );
  }
}