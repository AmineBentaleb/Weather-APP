import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theodo_weather/weather/domain/usecases/get_hourly_forecast_usecase.dart';
import 'package:theodo_weather/weather/presentation/cubit/weather_state.dart';


class WeatherCubit extends Cubit<WeatherState> {
  final GetHourlyForecastUseCase _getHourlyForecastUseCase;
  
  WeatherCubit({
    required GetHourlyForecastUseCase getHourlyForecastUseCase,
  }) : _getHourlyForecastUseCase = getHourlyForecastUseCase,
       super(const WeatherInitial());
  
  Future<void> loadHourlyForecast({bool forceRefresh = false}) async {
    emit(const WeatherLoading());
    
    final result = await _getHourlyForecastUseCase();
    
    result.fold(
      (failure) => emit(WeatherError(message: failure.message)),
      (hourlyForecast) => emit(WeatherLoaded(hourlyForecast: hourlyForecast)),
    );
  }
  
  Future<void> refreshWeather() async {
    await loadHourlyForecast(forceRefresh: true);
  }
}
