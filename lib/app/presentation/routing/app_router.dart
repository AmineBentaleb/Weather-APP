import 'package:auto_route/auto_route.dart';
import 'package:theodo_weather/home/presentation/screens/home_screen.dart';
import 'package:theodo_weather/weather/presentation/screens/weather_list_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: "Screen,Route")
class WeatherRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => <AutoRoute>[
    AutoRoute(
      initial: true,
      page: HomeRoute.page,
      path: "/",
    ),
    AutoRoute(
      page: WeatherListRoute.page,
      path: "/weather-list",
    ),
  ];
}
