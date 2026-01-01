import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  String baseUrl = 'http://api.weatherapi.com/v1/';
  String apiKey = '7f153ace7f0a450ab7480631251807';
  Future<WeatherModel?> getWeather({required String city}) async {
    WeatherModel? weatherModel;
    try {
      Uri uri = Uri.parse(
        "${baseUrl}forecast.json?key=$apiKey&q=$city&days=1&aqi=no",
      );
      var request = await http.get(uri);
      Map<String, dynamic> result = jsonDecode(request.body);
      weatherModel = WeatherModel.fromJson(result);
      return weatherModel;
    } catch (e) {
      throw Exception(e);
    }
  }
}
