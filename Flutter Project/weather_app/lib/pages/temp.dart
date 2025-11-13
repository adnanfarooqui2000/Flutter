import 'package:flutter/material.dart';
import 'package:weather/weather.dart';

class CurrentTemp extends StatelessWidget {
  final Weather? weather;
  const CurrentTemp({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text("${weather?.temperature?.celsius?.toStringAsFixed(0)} °C",
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w700)),
        Text("${weather?.temperature?.fahrenheit?.toStringAsFixed(0)} °F",
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w700)),
      ],
    );
  }
}
