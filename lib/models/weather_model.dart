import 'package:flutter/material.dart';

class WeatherModel {
  final String date, state, name, image;
  final double minTemp, maxTemp, temp;
  WeatherModel({
    required this.name,
    required this.image,
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.state,
    required this.temp,
  });
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    dynamic location = json["location"];
    dynamic day = json["forecast"]["forecastday"][0]['day'];
    return WeatherModel(
      date: location["localtime"],
      name: location["name"],
      maxTemp: day["maxtemp_c"],
      minTemp: day["mintemp_c"],
      state: json["current"]["condition"]["text"],
      image: json["current"]["condition"]["icon"],
      temp: day["avgtemp_c"],
    );
  }
  MaterialColor getColor() {
  String s = state.toLowerCase();
  if (s.contains("sunny") || s.contains("clear")) {
    return Colors.orange;  
  } 
  else if (s.contains("cloud")) {
    return Colors.blueGrey;  
  } 
  else if (s.contains("rain")) {
    return Colors.blue; 
  } 
  else if (s.contains("snow")) {
    return Colors.lightBlue; 
  } 
  else if (s.contains("storm") || s.contains("thunder")) {
    return Colors.deepPurple;
  }
  return Colors.grey;
}

}