import 'package:flutter/material.dart';
import 'package:weather_app/pages/date_time_info.dart';
import 'package:weather_app/pages/header.dart';
import 'package:weather_app/pages/icon.dart';
import 'package:weather_app/pages/info.dart';
import 'package:weather_app/pages/input.dart';
import 'package:weather_app/pages/service.dart';
import 'package:weather/weather.dart';
import 'package:weather_app/pages/temp.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Weather? _weather;
  final WeatherService _weatherService = WeatherService();

  @override
  void initState() {
    super.initState();
    _fetchWeather("Bhopal");
  }

  void _fetchWeather(String city) async {
    Weather? w = await _weatherService.getWeather(city);
    setState(() {
      _weather = w;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _weather == null
          ? const Center(child: CircularProgressIndicator())
          : _buildUI(),
    );
  }

  Widget _buildUI() {
    return Scrollbar(
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            WeatherInput(onSearch: _fetchWeather),
            LocationHeader(weather: _weather),
            SizedBox(height: MediaQuery.of(context).size.height * 0.08),
            DateTimeInfo(weather: _weather),
            SizedBox(height: MediaQuery.of(context).size.height * 0.05),
            WeatherIcon(weather: _weather),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
            CurrentTemp(weather: _weather),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
            ExtractInfo(weather: _weather),
            SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          ],
        ),
      ),
    );
  }
}
