import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/weather_cubit/weather_states.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';

class WeatherCubit extends Cubit<WeatherStates> {
  WeatherCubit(this.weatherService) : super(WeatherInit());
  final WeatherService weatherService;
  WeatherModel? weatherModel;
  void getWeather({required String city}) async {
    emit(WeatherLoading());
    try {
      weatherModel = await weatherService.getWeather(city: city);
      emit(WeatherSuccess());
    } catch (e) {
      emit(WeatherFailure());
    }
  }
}
