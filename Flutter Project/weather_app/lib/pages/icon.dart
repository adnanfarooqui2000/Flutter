import 'package:flutter/material.dart';
import 'package:weather/weather.dart';

class WeatherIcon extends StatelessWidget {
  final Weather? weather;
  const WeatherIcon({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return weather == null
        ? const SizedBox.shrink()
        : Column(
            children: [
              Image.network(
                  "https://openweathermap.org/img/wn/${weather!.weatherIcon}@2x.png"),
              Text(weather?.weatherDescription ?? "",
                  style: const TextStyle(fontSize: 10, color: Colors.black)),
            ],
          );
  }
}
