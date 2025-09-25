import 'package:flutter/material.dart';

class WeatherTimeHeader extends StatelessWidget {
  final DateTime time;

  const WeatherTimeHeader({
    super.key,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
