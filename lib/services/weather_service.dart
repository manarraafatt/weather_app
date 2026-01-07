import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  final Dio dio;
  final String baseUrl = 'http://api.weatherapi.com/v1';
  final String apiKey = 'key=76d7a0e84bb34eba9b1223111252512';

  WeatherService(this.dio);

  Future<WeatherModel> getWeather({required String city}) async {
    try {
      Response response = await dio.get(
        '$baseUrl/forecast.json?$apiKey&q=$city&days=1',
      );
      WeatherModel weatherModel = WeatherModel.fromjson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      final String errMessage =
          e.response?.data['error']['message'] ??
          'Ops There was an error , Try later';
          throw Exception(errMessage);
    }catch(e){
      log(e.toString());
      throw Exception('Ops There was an error , Try later');
    }
  }
}
