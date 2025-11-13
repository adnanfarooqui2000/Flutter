import 'package:flutter/material.dart';
import 'package:weather/weather.dart';

class LocationHeader extends StatelessWidget {
  final Weather? weather;
  const LocationHeader({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Text(
      weather?.areaName ?? "",
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
    );
  }
}
