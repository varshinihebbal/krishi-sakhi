import 'package:flutter/material.dart';

class WeatherWidget extends StatelessWidget {
  final String temperature;
  final String condition;

  const WeatherWidget({super.key, required this.temperature, required this.condition});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(temperature, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(condition, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
