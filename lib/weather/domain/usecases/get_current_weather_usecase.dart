import 'package:dartz/dartz.dart';
import 'package:theodo_weather/core/error/failures.dart';
import 'package:theodo_weather/weather/domain/entities/weather_models.dart';
import 'package:theodo_weather/weather/domain/repositories/weather_repository.dart';


/// Use case for getting current weather data
class GetCurrentWeatherUseCase {
  final WeatherRepository _repository;
  
  GetCurrentWeatherUseCase(this._repository);
  
  Future<Either<Failure, WeatherInterval>> call() async {
    return await _repository.getCurrentWeather();
  }
}
