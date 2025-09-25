import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:theodo_weather/core/error/failures.dart';
import 'package:theodo_weather/weather/data/datasources/weather_remote_datasource.dart';
import 'package:theodo_weather/core/config/environment.dart';

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final Dio _dio;
  
  WeatherRemoteDataSourceImpl(this._dio);
  
  @override
  Future<Either<Failure, Map<String, dynamic>>> getWeatherData() async {
    try {
      final response = await _dio.get(Environment.flavor.apiWeather);
      return Right(response.data);
    } on DioException catch (e) {
      return Left(_mapDioExceptionToFailure(e));
    } catch (e) {
      return Left(GeneralFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }
  
  Failure _mapDioExceptionToFailure(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkFailure(message: 'Connection timeout. Please check your internet connection.');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        if (statusCode == 404) {
          return ServerFailure(message: 'Weather data not found.');
        } else if (statusCode == 500) {
          return ServerFailure(message: 'Server error. Please try again later.');
        } else {
          return ServerFailure(message: 'An error occurred: ${error.response?.statusCode}');
        }
      case DioExceptionType.cancel:
        return GeneralFailure(message: 'Request was cancelled.');
      case DioExceptionType.connectionError:
        return NetworkFailure(message: 'No internet connection. Please check your network.');
      default:
        return GeneralFailure(message: 'An unexpected error occurred.');
    }
  }
}
