import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:weather_application/models/weather_model.dart';
import 'package:weather_application/services/weather_service.dart';
import 'package:weather_application/weather_screen.dart';

class SearchCountryScreen extends StatefulWidget {
  const SearchCountryScreen({super.key});

  @override
  State<SearchCountryScreen> createState() => _SearchCountryScreenState();
}

class _SearchCountryScreenState extends State<SearchCountryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Search City'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              onSubmitted: (value) async {
                WeatherModel weatherModel = await WeatherService(
                  dio: Dio(),
                ).getCurrentWeather(cityName: value);
                print(weatherModel);
              },
              decoration: InputDecoration(
                contentPadding: EdgeInsets.all(25),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                label: Text('Search'),
                hintText: 'Enter city name',
                suffixIcon: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => WeatherScreen()),
                    );
                  },
                  icon: Icon(Icons.search),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
