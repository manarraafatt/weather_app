import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubit/get_weather_cubit/weather_cubit.dart';
import 'package:weather_app/main.dart';

class SearchingPage extends StatelessWidget {
  const SearchingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: getWeatherTheme(
          BlocProvider.of<WeatherCubit>(context).weatherModel?.weatherState,
        ),
        title: Text("Search a city"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: TextField(
            onSubmitted: (value) async {
              var weatherCubit = BlocProvider.of<WeatherCubit>(context);
              weatherCubit.getWeather(city: value);
              Navigator.pop(context);
            },
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 32,
              ),
              hintText: "Enter city  name",
              labelText: "Search",
              suffixIcon: Icon(Icons.search),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: getWeatherTheme(
                    BlocProvider.of<WeatherCubit>(
                      context,
                    ).weatherModel?.weatherState,
                  ),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: getWeatherTheme(
                    BlocProvider.of<WeatherCubit>(
                      context,
                    ).weatherModel?.weatherState,
                  ),
                  width: 2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
