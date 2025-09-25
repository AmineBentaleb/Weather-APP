import 'package:dartz/dartz.dart';
import 'package:theodo_weather/core/error/failures.dart';
import 'package:theodo_weather/weather/domain/entities/weather_models.dart';


abstract class WeatherLocalDataSource {
  Future<Either<Failure, WeatherResponse?>> getCachedWeatherData();
  
  Future<Either<Failure, void>> cacheWeatherData(WeatherResponse data);
  
  Future<Either<Failure, bool>> isDataExpired();
}
