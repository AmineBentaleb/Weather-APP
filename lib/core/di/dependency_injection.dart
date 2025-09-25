import 'package:get_it/get_it.dart';
import 'package:theodo_weather/core/injection.dart';
import 'package:theodo_weather/home/injection.dart';
import 'package:theodo_weather/weather/injection.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDependencies() async {
  setupCoreFeature(getIt);
  
  setupHomeFeature(getIt);
  setupWeatherFeature(getIt);
}
