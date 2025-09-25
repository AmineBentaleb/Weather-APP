import 'package:flutter/material.dart';
import 'package:theodo_weather/extensions/lib/extensions.dart';

class WeatherLoadingIndicator extends StatelessWidget {
  final String? message;

  const WeatherLoadingIndicator({
    super.key,
    this.message,
  });

  @override
  Widget build(BuildContext context) => Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const CircularProgressIndicator(),
        if (message != null) ...[
          const SizedBox(height: 16),
          Text(
            message!,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ],
    ).center();
}
