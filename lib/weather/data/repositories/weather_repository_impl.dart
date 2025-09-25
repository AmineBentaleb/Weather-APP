import 'package:dartz/dartz.dart';
import 'package:theodo_weather/weather/data/datasources/weather_local_datasource.dart';
import 'package:theodo_weather/weather/data/datasources/weather_remote_datasource.dart';
import 'package:theodo_weather/core/error/failures.dart';
import 'package:theodo_weather/weather/domain/entities/weather_models.dart';
import 'package:theodo_weather/weather/domain/repositories/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource _remoteDataSource;
  final WeatherLocalDataSource _localDataSource;
  
  WeatherRepositoryImpl({
    required WeatherRemoteDataSource remoteDataSource,
    required WeatherLocalDataSource localDataSource,
  }) : _remoteDataSource = remoteDataSource,
       _localDataSource = localDataSource;
  
  @override
  Future<Either<Failure, WeatherResponse>> getWeatherData({bool forceRefresh = false}) async {
    if (!forceRefresh) {
      final cacheResult = await _localDataSource.isDataExpired();
      if (cacheResult.isRight() && !cacheResult.getOrElse(() => true)) {
        final cachedDataResult = await _localDataSource.getCachedWeatherData();
        if (cachedDataResult.isRight()) {
          final cachedData = cachedDataResult.getOrElse(() => null);
          if (cachedData != null) {
            return Right(cachedData);
          }
        }
      }
    }
    
    final remoteResult = await _remoteDataSource.getWeatherData();
    
    return remoteResult.fold(
      (failure) async {
        final cachedDataResult = await _localDataSource.getCachedWeatherData();
        if (cachedDataResult.isRight()) {
          final cachedData = cachedDataResult.getOrElse(() => null);
          if (cachedData != null) {
            return Right(cachedData);
          }
        }
        return Left(failure);
      },
      (responseData) async {
        try {
          final weatherResponse = WeatherResponse.fromJson(responseData);
          await _localDataSource.cacheWeatherData(weatherResponse);
          return Right(weatherResponse);
        } catch (e) {
          return Left(DataParsingFailure(message: 'Failed to parse weather data: ${e.toString()}'));
        }
      },
    );
  }
  
  @override
  Future<Either<Failure, List<WeatherInterval>>> getHourlyForecast() async {
    final result = await getWeatherData();
    
    return result.fold(
      (failure) => Left(failure),
      (weatherData) {
        try {
          final hourlyTimeline = weatherData.data.timelines
              .where((timeline) => timeline.timestep == '1h')
              .firstOrNull;
          
          if (hourlyTimeline == null) {
            return Left(DataParsingFailure(message: 'Hourly forecast data not available'));
          }
          
          return Right(hourlyTimeline.intervals);
        } catch (e) {
          return Left(DataParsingFailure(message: 'Failed to parse hourly forecast: ${e.toString()}'));
        }
      },
    );
  }
  
  @override
  Future<Either<Failure, WeatherInterval>> getCurrentWeather() async {
    final result = await getWeatherData();
    
    return result.fold(
      (failure) => Left(failure),
      (weatherData) {
        try {
          final currentTimeline = weatherData.data.timelines
              .where((timeline) => timeline.timestep == 'current')
              .firstOrNull;
          
          if (currentTimeline == null || currentTimeline.intervals.isEmpty) {
            return Left(DataParsingFailure(message: 'Current weather data not available'));
          }
          
          return Right(currentTimeline.intervals.first);
        } catch (e) {
          return Left(DataParsingFailure(message: 'Failed to parse current weather: ${e.toString()}'));
        }
      },
    );
  }
  
}
