import 'package:dartz/dartz.dart';
import 'package:theodo_weather/core/error/failures.dart';
import 'package:theodo_weather/weather/domain/entities/weather_models.dart';
import 'package:theodo_weather/weather/domain/repositories/weather_repository.dart';


/// Use case for getting weather data
class GetWeatherDataUseCase {
  final WeatherRepository _repository;
  
  GetWeatherDataUseCase(this._repository);
  
  Future<Either<Failure, WeatherResponse>> call({bool forceRefresh = false}) async {
    return await _repository.getWeatherData(forceRefresh: forceRefresh);
  }
}
