import 'package:dartz/dartz.dart';
import 'package:theodo_weather/core/error/failures.dart';

abstract class WeatherRemoteDataSource {
  Future<Either<Failure, Map<String, dynamic>>> getWeatherData();
}
