import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/weather_cubit/weather_cubit.dart';

// ignore: must_be_immutable
class Searchpage extends StatelessWidget {
  Searchpage({super.key});
  String? data;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search page"), backgroundColor: Colors.amber),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            onSubmitted: (value) async {
              data = value;
              BlocProvider.of<WeatherCubit>(context).getWeather(city: data!);
              Navigator.pop(context);
            },
            onChanged: (value) => data = value,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 33,
              ),
              hintText: "Enter a city",
              suffixIcon: GestureDetector(
                child: Icon(Icons.search),
                onTap: () async {
                  BlocProvider.of<WeatherCubit>(
                    context,
                  ).getWeather(city: data!);
                  Navigator.pop(context);
                },
              ),
              border: OutlineInputBorder(),
              label: Text("Search", style: TextStyle(color: Colors.amber)),
            ),
          ),
        ),
      ),
    );
  }
}
