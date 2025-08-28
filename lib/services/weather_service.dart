import 'package:dio/dio.dart';
import 'package:weather_application/models/weather_model.dart';

class WeatherService {
  final Dio dio;
  final String baseUrl = 'https://api.weatherapi.com/v1';
  final String apiKey = '048a3464fce6479e9aa175914252408';

  WeatherService({required this.dio});


  Future<WeatherModel> getCurrentWeather({required String cityName}) async {
    try {
    Response response = await dio.get(
      '$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=1&aqi=no&alerts=no',
    );

    
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      // print('Success');
      return weatherModel;
    } on DioException catch (e) {
      final String errorMsg =
          e.response?.data["error"]["message"] ?? "Oops was an error message";
      // print(errorMsg);
      throw Exception(errorMsg);
    } catch (e) {
      // print(e.toString());
      throw Exception('Error is : ${e.toString()}');
    }

    // if (response.statusCode == 200) {
    //   WeatherModel weatherModel = WeatherModel.fromJson(response.data);
    //   return weatherModel;
    // } else {
    //   final String errorMsg = response.data["error"]["message"];
    //   throw Exception(errorMsg);
    // }
  }
}
