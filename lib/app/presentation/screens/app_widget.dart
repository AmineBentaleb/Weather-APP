import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:theodo_weather/core/config/environment.dart';
import 'package:theodo_weather/core/presentation/theme/app_theme.dart';
import 'package:theodo_weather/app/presentation/routing/app_router.dart';

final WeatherRouter _weatherRouter = WeatherRouter();

class WeatherAppWidget extends StatelessWidget {
  const WeatherAppWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.linear(1.0),
      ),
      child: MaterialApp.router(
        title: Environment.flavor.appName,
        theme: appTheme,
        debugShowCheckedModeBanner: false,
        routerConfig: _weatherRouter.config(),
        builder: (context, child) {
          SystemChrome.setSystemUIOverlayStyle(
            SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Environment.flavor == Flavor.dev 
                  ? Brightness.dark 
                  : Brightness.light,
              systemNavigationBarColor: Theme.of(context).scaffoldBackgroundColor,
              systemNavigationBarIconBrightness: Environment.flavor == Flavor.dev 
                  ? Brightness.dark 
                  : Brightness.light,
            ),
          );
          return child ?? const SizedBox.shrink();
        },
      ),
    );
  }
}
