import 'package:flutter/material.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Weather App'),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.search))],
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.orange, Colors.orangeAccent, Colors.white],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'London',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            Text('updated at 10:15', style: TextStyle(fontSize: 30)),
            SizedBox(height: 30),
            Row(spacing: 70,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/sun(1).png',width: 30, ),
                Text(
                  '18.0',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                Column(
                  children: [
                    Text('MaxTemp: 24', style: TextStyle(fontSize: 15)),
                    Text('MinTemp: 12', style: TextStyle(fontSize: 15)),
                  ],
                ),
              ],
            ),SizedBox(height: 30,),
             Text(
              'Sunny',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
