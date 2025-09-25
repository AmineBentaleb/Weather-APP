import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:theodo_weather/core/config/environment.dart';
import 'package:theodo_weather/extensions/lib/extensions.dart';
import 'package:theodo_weather/core/presentation/widgets/weather_app_bar.dart';
import 'package:theodo_weather/home/presentation/widgets/info_card.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: WeatherAppBar(
        title: Environment.flavor.appName,
      ),
      body: _buildBody(),
    );

  Widget _buildBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildHeader(),
        const SizedBox(height: 32),
        _buildInfoCards(),
        const SizedBox(height: 32),
        _buildActionButton(),
      ],
    ).center();
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Icon(
          Icons.wb_sunny,
          size: 64,
          color: Colors.orange,
        ),
        const SizedBox(height: 16),
        Text(
          'Weather App',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCards() {
    return Column(
      children: [
        InfoCard(
          title: 'Environment',
          subtitle: Environment.flavor.readableName,
          additionalInfo: 'Current environment configuration',
        ),
        InfoCard(
          title: 'API Configuration',
          subtitle: Environment.flavor.baseUrl,
          additionalInfo: 'Base URL for weather data',
        ),
      ],
    );
  }

  Widget _buildActionButton() {
    return ElevatedButton(
      onPressed: () {
        context.router.pushNamed('/weather-list');
      },
      child: const Text('View Weather Forecast'),
    );
  }
}
