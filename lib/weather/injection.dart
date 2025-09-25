import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:theodo_weather/weather/presentation/cubit/weather_cubit.dart';
import 'data/datasources/weather_local_datasource.dart';
import 'data/datasources/weather_local_datasource_impl.dart';
import 'data/datasources/weather_remote_datasource.dart';
import 'data/datasources/weather_remote_datasource_impl.dart';
import 'data/repositories/weather_repository_impl.dart';
import 'domain/repositories/weather_repository.dart';
import 'domain/usecases/get_current_weather_usecase.dart';
import 'domain/usecases/get_hourly_forecast_usecase.dart';
import 'domain/usecases/get_weather_data_usecase.dart';

void setupWeatherFeature(GetIt getIt) {
  // Data Sources
  getIt.registerLazySingleton<WeatherRemoteDataSource>(
    () => WeatherRemoteDataSourceImpl(getIt<Dio>()),
  );
  
  getIt.registerLazySingleton<WeatherLocalDataSource>(
    () => WeatherLocalDataSourceImpl(),
  );
  
  // Repository
  getIt.registerLazySingleton<WeatherRepository>(
    () => WeatherRepositoryImpl(
      remoteDataSource: getIt<WeatherRemoteDataSource>(),
      localDataSource: getIt<WeatherLocalDataSource>(),
    ),
  );
  
  // Use Cases
  getIt.registerLazySingleton<GetWeatherDataUseCase>(
    () => GetWeatherDataUseCase(getIt<WeatherRepository>()),
  );
  
  getIt.registerLazySingleton<GetHourlyForecastUseCase>(
    () => GetHourlyForecastUseCase(getIt<WeatherRepository>()),
  );
  
  getIt.registerLazySingleton<GetCurrentWeatherUseCase>(
    () => GetCurrentWeatherUseCase(getIt<WeatherRepository>()),
  );
  
  // Cubit
  getIt.registerFactory<WeatherCubit>(
    () => WeatherCubit(
      getHourlyForecastUseCase: getIt<GetHourlyForecastUseCase>(),
    ),
  );
}
