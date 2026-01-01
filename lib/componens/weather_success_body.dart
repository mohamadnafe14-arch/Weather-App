import 'package:flutter/material.dart';
import 'package:weather_app/models/weather_model.dart';

// ignore: must_be_immutable
class WeatherSuccessBody extends StatelessWidget {
   WeatherSuccessBody( {super.key, required this.weatherModel});

   WeatherModel? weatherModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            weatherModel!.getColor(),
            weatherModel!.getColor()[300]!,
            weatherModel!.getColor()[100]!,
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Spacer(flex: 2),
          Text(weatherModel!.name, style: TextStyle(fontSize: 24)),
          Text('updated at: ${weatherModel!.date.split(" ")[0]}'),
          Text(weatherModel!.date.split(" ")[1]),
          Spacer(flex: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Image.network(
                "https:${weatherModel!.image}",
                width: 100,
                height: 100,
                fit: BoxFit.contain,
              ),
              Text(
                weatherModel!.temp.toInt().toString(),
                style: TextStyle(fontSize: 24),
              ),
              Column(
                children: [
                  Text(
                    "min temp : ${weatherModel!.minTemp.toInt().toString()}",
                  ),
                  Text(
                    "max temp : ${weatherModel!.maxTemp.toInt().toString()}",
                  ),
                ],
              ),
            ],
          ),
          Spacer(flex: 1),
          Text(
            weatherModel!.state,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Spacer(flex: 9),
        ],
      ),
    );
  }
}
