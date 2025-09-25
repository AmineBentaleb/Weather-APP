import 'dart:io' show Platform;

class Environment {
  Environment._();

  static const String _env = String.fromEnvironment("ENV", defaultValue: "dev");

  static Flavor get flavor => _env.toFlavor;
}

enum Flavor { dev, prod }

extension FlavorExtensions on Flavor {
  String get readableName {
    if (this == Flavor.dev) {
      return "dev";
    }
    if (this == Flavor.prod) {
      return "prod";
    }
    throw Exception("invalid flavor string: $this");
  }

  String get baseUrl {
    if (Environment.flavor == Flavor.dev) {
      if (Platform.isAndroid) {
        return "http://10.0.2.2:3000";
      } else if (Platform.isIOS) {
        return "http://127.0.0.1:3000";
      } else {
        return "http://localhost:3000";
      }
    }
    return "https://api.weather.com";
  }

  String get _baseUrl => baseUrl;

  String get apiWeather => "$_baseUrl/weather";

  Duration get connectTimeout => Environment.flavor == Flavor.dev
      ? const Duration(seconds: 30)
      : const Duration(seconds: 15);

  Duration get receiveTimeout => Environment.flavor == Flavor.dev
      ? const Duration(seconds: 30)
      : const Duration(seconds: 15);

  bool get enableLogging => Environment.flavor == Flavor.dev;

  Duration get cacheExpiration => Environment.flavor == Flavor.dev
      ? const Duration(minutes: 5)
      : const Duration(minutes: 15);

  String get appName =>
      Environment.flavor == Flavor.dev ? "Weather App - Dev" : "Weather App";

  String get appVersion =>
      Environment.flavor == Flavor.dev ? "1.0.0-dev" : "1.0.0";
}

extension _StringExtensions on String {
  Flavor get toFlavor {
    if (this == "dev") {
      return Flavor.dev;
    }
    if (this == "prod") {
      return Flavor.prod;
    }
    throw Exception("invalid flavor string: $this");
  }
}
