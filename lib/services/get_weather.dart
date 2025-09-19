import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:weather_app/models/weather.dart';

class GetWeather {
  static final String _apiKey = "915abc3be8ab3b650c619dd6ca2fc85b";
  static final String _weatherBase =
      "https://api.openweathermap.org/data/2.5/weather";

  Future<Weather> fetchWeather(String cityName) async {
    final q = cityName;
    final url = Uri.parse("$_weatherBase?q=$q&units=metric&appid=$_apiKey");

    final res = await http.get(url);

    if (res.statusCode != 200) {
      throw Exception("Error");
    }

    final m = jsonDecode(res.body) as Map<String, dynamic>;
    final list = m['weather'] as List;
    final w0 = list.first as Map<String, dynamic>;

    return Weather(
      city: (m['name'] as String?) ?? cityName,
      temp: (m['main']['temp'] as num).toDouble(),
      maxTemp: (m['main']['temp_max'] as num).toDouble(),
      windSpeed: (m['wind']['speed'] as num).toDouble(),
      humidity: (m['main']['humidity'] as num).toInt(),
      description: w0['description'] as String,
    );
  }
}
