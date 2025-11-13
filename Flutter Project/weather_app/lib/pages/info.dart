import 'package:flutter/material.dart';
import 'package:weather/weather.dart';

class ExtractInfo extends StatelessWidget {
  final Weather? weather;
  const ExtractInfo({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return weather == null
        ? const SizedBox.shrink()
        : Container(
            height: MediaQuery.sizeOf(context).height * 0.15,
            width: MediaQuery.sizeOf(context).width * 0.50,
            decoration: BoxDecoration(
              color: Colors.blueGrey,
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      "Max: ${weather?.tempMax?.celsius?.toStringAsFixed(0)}°C",
                      style: const TextStyle(fontSize: 15, color: Colors.white),
                    ),
                    Text(
                      "Min: ${weather?.tempMin?.celsius?.toStringAsFixed(0)}°C",
                      style: const TextStyle(fontSize: 15, color: Colors.white),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      "Max: ${weather?.tempMax?.fahrenheit?.toStringAsFixed(0)}°F",
                      style: const TextStyle(fontSize: 15, color: Colors.white),
                    ),
                    Text(
                      "Min: ${weather?.tempMin?.fahrenheit?.toStringAsFixed(0)}°F",
                      style: const TextStyle(fontSize: 15, color: Colors.white),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      "Wind: ${weather?.windSpeed?.toStringAsFixed(0)} m/s",
                      style: const TextStyle(fontSize: 15, color: Colors.white),
                    ),
                    Text(
                      "Humidity: ${weather?.humidity?.toStringAsFixed(0)}%",
                      style: const TextStyle(fontSize: 15, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          );
  }
}
