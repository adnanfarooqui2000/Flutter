import 'package:flutter/material.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _cityController = TextEditingController();
  // ignore: prefer_typing_uninitialized_variables
  var _weather;
  final wf = WeatherService(); 

  void fetchWeather(String city) {
    wf.currentWeatherByCityName(city).then((w) {
      setState(() {
        _weather = w;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Weather App")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _cityController,
              decoration: InputDecoration(
                labelText: "Enter city name",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    fetchWeather(_cityController.text);
                  },
                ),
              ),
              onSubmitted: (value) {
                fetchWeather(value);
              },
            ),
            const SizedBox(height: 20),
            _weather != null
                ? Text(
                    "Weather: $_weather") 
                : const Text("Enter a city to get weather info"),
          ],
        ),
      ),
    );
  }
}

class WeatherService {
  Future<String> currentWeatherByCityName(String city) async {
    await Future.delayed(const Duration(seconds: 2));
    return "Sunny, 30°C"; 
  }
}
