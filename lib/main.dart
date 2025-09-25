import 'package:flutter/material.dart';
import 'package:theodo_weather/core/di/dependency_injection.dart';
import 'package:theodo_weather/app/presentation/screens/app_widget.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await setupDependencies();
  
  runApp(const WeatherAppWidget());
}

