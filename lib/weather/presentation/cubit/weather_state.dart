import 'package:equatable/equatable.dart';
import 'package:theodo_weather/weather/domain/entities/weather_models.dart';


abstract class WeatherState extends Equatable {
  const WeatherState();
  
  @override
  List<Object?> get props => [];
}

class WeatherInitial extends WeatherState {
  const WeatherInitial();
}

class WeatherLoading extends WeatherState {
  const WeatherLoading();
}

class WeatherLoaded extends WeatherState {
  final List<WeatherInterval> hourlyForecast;
  
  const WeatherLoaded({required this.hourlyForecast});
  
  @override
  List<Object?> get props => [hourlyForecast];
}

class WeatherError extends WeatherState {
  final String message;
  
  const WeatherError({required this.message});
  
  @override
  List<Object?> get props => [message];
}
