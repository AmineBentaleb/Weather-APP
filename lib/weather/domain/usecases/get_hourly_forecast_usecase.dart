import 'package:dartz/dartz.dart';
import 'package:theodo_weather/core/error/failures.dart';
import 'package:theodo_weather/weather/domain/entities/weather_models.dart';
import 'package:theodo_weather/weather/domain/repositories/weather_repository.dart';


/// Use case for getting hourly weather forecast
class GetHourlyForecastUseCase {
  final WeatherRepository _repository;
  
  GetHourlyForecastUseCase(this._repository);
  
  Future<Either<Failure, List<WeatherInterval>>> call() async {
    return await _repository.getHourlyForecast();
  }
}
