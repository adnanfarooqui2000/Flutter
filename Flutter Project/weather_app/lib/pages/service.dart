import 'package:weather/weather.dart';
import 'package:weather_app/consts.dart';

class WeatherService {
  final WeatherFactory _wf = WeatherFactory(open_weather_API_key);

  Future<Weather?> getWeather(String city) async {
    try {
      return await _wf.currentWeatherByCityName(city);
    } catch (e) {
      return null;
    }
  }
}
