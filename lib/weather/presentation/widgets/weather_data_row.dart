import 'package:flutter/material.dart';
import 'package:theodo_weather/weather/domain/entities/weather_models.dart';


class WeatherDataRow extends StatelessWidget {
  final WeatherValues values;

  const WeatherDataRow({
    super.key,
    required this.values,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildWeatherItem(
          context: context,
          icon: Icons.thermostat,
          label: 'Temperature',
          value: '${values.temperature.toStringAsFixed(1)}°F',
        ),
        _buildWeatherItem(
          context: context,
          icon: Icons.air,
          label: 'Wind Speed',
          value: '${values.windSpeed.toStringAsFixed(1)} mph',
        ),
        _buildWeatherItem(
          context: context,
          icon: Icons.thermostat_outlined,
          label: 'Feels Like',
          value: '${values.temperatureApparent.toStringAsFixed(1)}°F',
        ),
      ],
    );
  }

  Widget _buildWeatherItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          size: 24,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
