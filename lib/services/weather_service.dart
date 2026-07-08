import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/weather_model.dart';

class WeatherService {
  static const String apiKey = "7946f40de19e465a8c199291f0e355de";

  // Fetch weather by city name
  Future<WeatherModel?> getWeather(String city) async {
    final url = Uri.parse(
      "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric",
    );

    final response = await http.get(url);

    print("City API Status Code: ${response.statusCode}");
    print("City API Response: ${response.body}");

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(jsonDecode(response.body));
    }

    return null;
  }

  // Fetch weather using current latitude & longitude
  Future<WeatherModel?> getWeatherByLocation(
    double latitude,
    double longitude,
  ) async {
    final url = Uri.parse(
      "https://api.openweathermap.org/data/2.5/weather?lat=$latitude&lon=$longitude&appid=$apiKey&units=metric",
    );

    final response = await http.get(url);

    print("Location API Status Code: ${response.statusCode}");
    print("Location API Response: ${response.body}");

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(jsonDecode(response.body));
    }

    return null;
  }
}
