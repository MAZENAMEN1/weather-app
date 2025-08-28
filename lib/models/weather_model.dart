
class WeatherModel {
  final String cityName;
  final String lastDate;
  final double temp;
  final String weatherCondition;
  final String image;
  final double maxTemp;
  final double minTemp;

  WeatherModel({
    required this.cityName,
    required this.lastDate,
    required this.temp,
    required this.weatherCondition,
    required this.image,
    required this.maxTemp,
    required this.minTemp,
  });

  factory WeatherModel.fromJson(json) {
    return WeatherModel(
      cityName: json["location"]["name"],
      lastDate: json["current"]["last_updated"],
      temp: json["current"]["temp_c"],
      weatherCondition: json["current"]["condition"]["text"],
      image: json["current"]["condition"]["icon"],
      maxTemp: json["forecast"]["forecastday"][0]["day"]["maxtemp_c"],
      minTemp: json["forecast"]["forecastday"][0]["day"]["mintemp_c"],
    );
  }
}
