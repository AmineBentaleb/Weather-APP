import 'package:dartz/dartz.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:theodo_weather/core/error/failures.dart';
import 'package:theodo_weather/core/error/exceptions.dart';
import 'package:theodo_weather/core/config/environment.dart';
import 'package:flutter/foundation.dart';
import 'package:theodo_weather/weather/data/datasources/weather_local_datasource.dart';
import 'package:theodo_weather/weather/domain/entities/weather_models.dart';

class WeatherLocalDataSourceImpl implements WeatherLocalDataSource {
  static const String _weatherBoxName = 'weather_cache';
  static const String _weatherDataKey = 'weather_data';
  static const String _lastUpdatedKey = 'last_updated';
  
  Box? _weatherBox;
  
  @override
  Future<Either<Failure, WeatherResponse?>> getCachedWeatherData() async {
    try {
      if (_weatherBox == null) {
        await _init();
      }
      
      final data = _weatherBox!.get(_weatherDataKey) as WeatherResponse?;
      
      if (data != null && Environment.flavor.enableLogging) {
        debugPrint('Weather data retrieved from cache');
      }
      
      return Right(data);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to retrieve weather data from cache: ${e.toString()}'));
    }
  }
  
  @override
  Future<Either<Failure, void>> cacheWeatherData(WeatherResponse data) async {
    try {
      if (_weatherBox == null) {
        await _init();
      }
      
      await _weatherBox!.put(_weatherDataKey, data);
      await _weatherBox!.put(_lastUpdatedKey, DateTime.now().toIso8601String());
      
      if (Environment.flavor.enableLogging) {
        debugPrint('Weather data cached successfully');
      }
      
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to cache weather data: ${e.toString()}'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> isDataExpired() async {
    try {
      if (_weatherBox == null) {
        await _init();
      }
      
      final lastUpdatedString = _weatherBox!.get(_lastUpdatedKey) as String?;
      if (lastUpdatedString == null) return const Right(true);
      
      final lastUpdated = DateTime.parse(lastUpdatedString);
      final now = DateTime.now();
      final expiration = Environment.flavor.cacheExpiration;
      
      return Right(now.difference(lastUpdated) > expiration);
    } catch (e) {
      return Left(CacheFailure(message: 'Failed to check cache expiration: ${e.toString()}'));
    }
  }
  
  Future<void> _init() async {
    if (!Hive.isAdapterRegistered(0)) {
      await Hive.initFlutter();
    }
    
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(WeatherResponseAdapter());
    if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(WeatherDataAdapter());
    if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(WeatherTimelineAdapter());
    if (!Hive.isAdapterRegistered(3)) Hive.registerAdapter(WeatherIntervalAdapter());
    if (!Hive.isAdapterRegistered(4)) Hive.registerAdapter(WeatherValuesAdapter());
    if (!Hive.isAdapterRegistered(5)) Hive.registerAdapter(WeatherWarningAdapter());
    if (_weatherBox == null || !_weatherBox!.isOpen) {
      _weatherBox = await Hive.openBox(_weatherBoxName);
    }
    
    if (Environment.flavor.enableLogging) {
      debugPrint('Hive cache service initialized');
    }
  }
  
  Future<void> clearCache() async {
    try {
      if (_weatherBox == null) {
        await _init();
      }
      await _weatherBox!.clear();
      if (Environment.flavor.enableLogging) {
        debugPrint('Cache cleared');
      }
    } catch (e) {
      throw CacheException(message: 'Failed to clear cache: ${e.toString()}');
    }
  }
  
  Future<void> close() async {
    await _weatherBox?.close();
  }
}
