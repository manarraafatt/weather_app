import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubit/get_weather_cubit/weather_cubit.dart';
import 'package:weather_app/cubit/get_weather_cubit/weather_state.dart';
import 'package:weather_app/pages/home_page.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WeatherCubit(),
      child: Builder(
        builder: (context) => BlocBuilder<WeatherCubit, WeatherState>(
          builder: (context, state) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                primarySwatch: getWeatherTheme(
                  BlocProvider.of<WeatherCubit>(
                    context,
                  ).weatherModel?.weatherState,
                ),
              ),
              home: Scaffold(body: HomePage()),
            );
          },
        ),
      ),
    );
  }
}

MaterialColor getWeatherTheme(String? condition) {
  if (condition == null) {
    return Colors.blue;
  }
  if (condition == 'Sunny' || condition == 'Clear') {
    return Colors.amber;
  } else if (condition == 'Partly cloudy') {
    return Colors.lightBlue;
  } else if (condition == 'Cloudy') {
    return Colors.grey;
  } else if (condition == 'Overcast') {
    return Colors.blueGrey;
  } else if (condition == 'Mist' ||
      condition == 'Fog' ||
      condition == 'Freezing fog') {
    return Colors.grey;
  } else if (condition == 'Patchy light rain' ||
      condition == 'Light rain' ||
      condition == 'Patchy rain possible' ||
      condition == 'Light rain shower' ||
      condition == 'Patchy light rain with thunder') {
    return Colors.lightBlue;
  } else if (condition == 'Moderate rain' ||
      condition == 'Moderate rain at times' ||
      condition == 'Moderate or heavy rain shower' ||
      condition == 'Moderate or heavy rain with thunder') {
    return Colors.blue;
  } else if (condition == 'Heavy rain' ||
      condition == 'Heavy rain at times' ||
      condition == 'Torrential rain shower') {
    return Colors.indigo;
  } else if (condition == 'Patchy light snow' ||
      condition == 'Light snow' ||
      condition == 'Light snow showers') {
    return Colors.cyan;
  } else if (condition == 'Patchy moderate snow' ||
      condition == 'Moderate snow' ||
      condition == 'Moderate or heavy snow showers') {
    return Colors.lightBlue;
  } else if (condition == 'Patchy heavy snow' ||
      condition == 'Heavy snow' ||
      condition == 'Blizzard') {
    return Colors.blueGrey;
  } else if (condition == 'Ice pellets' ||
      condition == 'Light showers of ice pellets' ||
      condition == 'Moderate or heavy showers of ice pellets') {
    return Colors.teal;
  } else if (condition == 'Light sleet' ||
      condition == 'Moderate or heavy sleet' ||
      condition == 'Light sleet showers' ||
      condition == 'Moderate or heavy sleet showers') {
    return Colors.cyan;
  } else if (condition == 'Thundery outbreaks possible') {
    return Colors.deepPurple;
  } else {
    return Colors.blue;
  }
}

