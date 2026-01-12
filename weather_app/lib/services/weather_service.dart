import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherService {
  static const String apikey = '262dd86cc5ac75c09bc0189efde07b10';
  static const String baseUrl = 'https://openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
    try {
      final String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';
      final http.Response response = await http.get(Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );
      if  (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
      }
      else if (response.statusCode == 484) {
        throw Exception('City not found. pls check the spelling');
      }
      else {
        throw Exception ('field to load weather. Status: $(response.statusCode)');
      }
    }
    catch (e) {
      throw Exception('Failed to load weather: $e');
    }
  }
}






