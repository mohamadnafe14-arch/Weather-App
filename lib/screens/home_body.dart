import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/componens/weather_init_body.dart';
import 'package:weather_app/componens/weather_success_body.dart';
import 'package:weather_app/cubits/weather_cubit/weather_cubit.dart';
import 'package:weather_app/cubits/weather_cubit/weather_states.dart';
import 'package:weather_app/screens/search_page.dart';

class Homebody extends StatelessWidget {
  const Homebody({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: BlocProvider.of<WeatherCubit>(context).weatherModel?.getColor() ?? Colors.blue,
        title: Text("Weather"),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Searchpage()),
            ),
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: BlocBuilder<WeatherCubit, WeatherStates>(
        builder: (context, state) {
          if (state is WeatherInit) {
            return WeatherInitBody();
          } else if (state is WeatherSuccess) {
            return WeatherSuccessBody(weatherModel:BlocProvider.of<WeatherCubit>(context).weatherModel);
          } else if (state is WeatherFailure) {
            return Center(child: Text("Something went wrong"));
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
