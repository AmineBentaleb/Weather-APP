import 'package:flutter/material.dart';
import 'package:theodo_weather/extensions/lib/extensions.dart';
import 'package:theodo_weather/weather/domain/entities/weather_models.dart';
import 'package:theodo_weather/weather/presentation/widgets/weather_data_row.dart';
import 'package:theodo_weather/weather/presentation/widgets/weather_time_header.dart';

class WeatherForecastCard extends StatelessWidget {
  final WeatherInterval interval;

  const WeatherForecastCard({
    super.key,
    required this.interval,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WeatherTimeHeader(time: interval.startTime),
          const SizedBox(height: 12),
          WeatherDataRow(values: interval.values),
        ],
      ).paddingAll(16),
    );
  }
}
