import 'package:flutter/material.dart';
class WeatherInitBody extends StatelessWidget {
  const WeatherInitBody({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Hello into", style: TextStyle(fontSize: 40)),
          Text('Our app', style: TextStyle(fontSize: 65)),
        ],
      ),
    );
  }
}