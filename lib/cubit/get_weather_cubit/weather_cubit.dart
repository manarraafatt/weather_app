import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubit/get_weather_cubit/weather_state.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';

class WeatherCubit extends Cubit <WeatherState>{
  WeatherCubit() : super(NoWeatherState());

  WeatherModel? weatherModel;

  getWeather({required String city}) async {
    try {
  weatherModel = await WeatherService(Dio()).getWeather(city: city);
  emit(LoadedState(weatherModel!));
} catch (e) {
  emit(FailurState(
    e.toString(),
  ));
}
  }
}