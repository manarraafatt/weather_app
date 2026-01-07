import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubit/get_weather_cubit/weather_cubit.dart';
import 'package:weather_app/cubit/get_weather_cubit/weather_state.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/pages/searching_page.dart';
import 'package:weather_app/widgets/no_weather.dart';
// import 'package:weather_app/widgets/no_weather.dart';
import 'package:weather_app/widgets/weather_info.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Weather"),
        backgroundColor: getWeatherTheme(BlocProvider.of<WeatherCubit>(
                    context,
                  ).weatherModel?.weatherState,),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return SearchingPage();
                  },
                ),
              );
            },
            icon: Icon(Icons.search),
            // color: Colors.white,
          ),
        ],
      ),
      body: BlocBuilder<WeatherCubit , WeatherState>(
        builder: (context, state) {
          if(state is NoWeatherState){
            return NoWeather();
          } else if (state is LoadedState){
            return WeatherInfo(
              weather: state.weatherModel,
            );
          } else{
            return Text('There was an error , Try later');
          }
        },
      ),
    );
  }
}
