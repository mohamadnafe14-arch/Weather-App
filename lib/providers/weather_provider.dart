import 'package:flutter/material.dart';
import 'package:weather_app/models/weather_model.dart';
class WeatherProvider extends ChangeNotifier  {
  WeatherModel? weatherModel;
  void setWeatherModel(WeatherModel? weatherModel) {
    this.weatherModel = weatherModel;
    notifyListeners();
  }
}
