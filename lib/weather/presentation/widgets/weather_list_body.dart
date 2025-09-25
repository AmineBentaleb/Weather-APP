import 'package:flutter/material.dart';
import 'package:theodo_weather/extensions/lib/extensions.dart';
import 'package:theodo_weather/weather/presentation/cubit/weather_state.dart';
import 'package:theodo_weather/weather/presentation/widgets/weather_empty_state.dart';
import 'package:theodo_weather/weather/presentation/widgets/weather_error_message.dart';
import 'package:theodo_weather/weather/presentation/widgets/weather_forecast_card.dart';
import 'package:theodo_weather/weather/presentation/widgets/weather_loading_indicator.dart';

class WeatherListBody extends StatelessWidget {
  final WeatherState state;
  final VoidCallback onRefresh;
  final VoidCallback onRetry;

  const WeatherListBody({
    super.key,
    required this.state,
    required this.onRefresh,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return _buildBody(context);
  }

  Widget _buildBody(BuildContext context) {
    if (state is WeatherLoading) {
      return const WeatherLoadingIndicator(
        message: 'Loading weather data...',
      );
    }

    if (state is WeatherError) {
      return WeatherErrorMessage(
        errorMessage: (state as WeatherError).message,
        onReloadClicked: onRetry,
      );
    }

    if (state is WeatherLoaded) {
      final loadedState = state as WeatherLoaded;
      if (loadedState.hourlyForecast.isEmpty) {
        return WeatherEmptyState(
          message: 'No weather data available',
          actionLabel: 'Refresh',
          onAction: onRefresh,
        );
      }

      return RefreshIndicator(
        onRefresh: () async => onRefresh(),
        child: ListView.builder(
          itemCount: loadedState.hourlyForecast.length,
          itemBuilder: (context, index) {
            final interval = loadedState.hourlyForecast[index];
            return WeatherForecastCard(interval: interval);
          },
        ).paddingAll(16),
      );
    }

    return const WeatherLoadingIndicator(
      message: 'Initializing...',
    );
  }
}
