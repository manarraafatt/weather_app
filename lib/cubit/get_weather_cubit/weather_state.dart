import 'package:weather_app/models/weather_model.dart';

class WeatherState {}

class NoWeatherState extends WeatherState {}

class LoadedState extends WeatherState {
  final WeatherModel weatherModel;

  LoadedState(this.weatherModel);
}

class FailurState extends WeatherState {
  final String errMessage;

  FailurState(this.errMessage);
}