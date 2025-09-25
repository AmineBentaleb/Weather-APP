import 'package:dartz/dartz.dart';
import 'package:theodo_weather/core/error/failures.dart';
import 'package:theodo_weather/weather/domain/entities/weather_models.dart';


/// Abstract repository interface for weather data
abstract class WeatherRepository {
  Future<Either<Failure, WeatherResponse>> getWeatherData({bool forceRefresh = false});
  
  Future<Either<Failure, List<WeatherInterval>>> getHourlyForecast();
  
  Future<Either<Failure, WeatherInterval>> getCurrentWeather();
}
