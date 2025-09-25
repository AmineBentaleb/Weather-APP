import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:theodo_weather/core/presentation/widgets/weather_app_bar.dart';
import 'package:theodo_weather/weather/presentation/cubit/weather_cubit.dart';
import 'package:theodo_weather/weather/presentation/cubit/weather_state.dart';
import 'package:theodo_weather/weather/presentation/widgets/weather_list_body.dart';

@RoutePage()
class WeatherListScreen extends StatefulWidget {
  const WeatherListScreen({super.key});

  @override
  State<WeatherListScreen> createState() => _WeatherListScreenState();
}

class _WeatherListScreenState extends State<WeatherListScreen> {
  late final WeatherCubit _weatherCubit;

  @override
  void initState() {
    super.initState();
    _weatherCubit = GetIt.instance<WeatherCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _weatherCubit.loadHourlyForecast();
    });
  }

  @override
  void dispose() {
    _weatherCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: const WeatherAppBar(
        title: '24-Hour Weather Forecast',
      ),
      body: BlocBuilder<WeatherCubit, WeatherState>(
        bloc: _weatherCubit,
        builder: (context, state) {
          return WeatherListBody(
            state: state,
            onRefresh: () => _weatherCubit.refreshWeather(),
            onRetry: () => _weatherCubit.refreshWeather(),
          );
        },
      ),
    );
}
