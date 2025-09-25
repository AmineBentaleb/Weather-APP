import "package:flutter/material.dart";
import "package:theodo_weather/extensions/lib/extensions.dart";

class WeatherErrorMessage extends StatelessWidget {
  final String errorMessage;
  final VoidCallback onReloadClicked;

  const WeatherErrorMessage({
    super.key,
    required this.errorMessage,
    required this.onReloadClicked,
  });

  @override
  Widget build(BuildContext context) => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Icon(Icons.error_outline, size: 64, color: Colors.red),
      const SizedBox(height: 16),
      Text(
        'Error loading weather data',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const SizedBox(height: 8),
      Text(
        errorMessage,
        style: Theme.of(context).textTheme.bodyMedium,
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 16),
      ElevatedButton(
        onPressed: onReloadClicked,
        child: const Text('Retry'),
      ),
    ],
  ).center();
}
