import 'package:hive/hive.dart';

part 'weather_models.g.dart';

@HiveType(typeId: 0)
class WeatherResponse extends HiveObject {
  @HiveField(0)
  final WeatherData data;
  
  @HiveField(1)
  final List<WeatherWarning> warnings;

  WeatherResponse({
    required this.data,
    required this.warnings,
  });

  factory WeatherResponse.fromJson(Map<String, dynamic> json) {
    return WeatherResponse(
      data: WeatherData.fromJson(json['data']),
      warnings: (json['warnings'] as List<dynamic>?)
          ?.map((warning) => WeatherWarning.fromJson(warning))
          .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.toJson(),
      'warnings': warnings.map((warning) => warning.toJson()).toList(),
    };
  }
}

@HiveType(typeId: 1)
class WeatherData extends HiveObject {
  @HiveField(0)
  final List<WeatherTimeline> timelines;

  WeatherData({
    required this.timelines,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    return WeatherData(
      timelines: (json['timelines'] as List<dynamic>)
          .map((timeline) => WeatherTimeline.fromJson(timeline))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'timelines': timelines.map((timeline) => timeline.toJson()).toList(),
    };
  }
}

@HiveType(typeId: 2)
class WeatherTimeline extends HiveObject {
  @HiveField(0)
  final String timestep;
  
  @HiveField(1)
  final DateTime startTime;
  
  @HiveField(2)
  final DateTime endTime;
  
  @HiveField(3)
  final List<WeatherInterval> intervals;

  WeatherTimeline({
    required this.timestep,
    required this.startTime,
    required this.endTime,
    required this.intervals,
  });

  factory WeatherTimeline.fromJson(Map<String, dynamic> json) {
    return WeatherTimeline(
      timestep: json['timestep'],
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      intervals: (json['intervals'] as List<dynamic>)
          .map((interval) => WeatherInterval.fromJson(interval))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'timestep': timestep,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'intervals': intervals.map((interval) => interval.toJson()).toList(),
    };
  }
}

@HiveType(typeId: 3)
class WeatherInterval extends HiveObject {
  @HiveField(0)
  final DateTime startTime;
  
  @HiveField(1)
  final WeatherValues values;

  WeatherInterval({
    required this.startTime,
    required this.values,
  });

  factory WeatherInterval.fromJson(Map<String, dynamic> json) {
    return WeatherInterval(
      startTime: DateTime.parse(json['startTime']),
      values: WeatherValues.fromJson(json['values']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'startTime': startTime.toIso8601String(),
      'values': values.toJson(),
    };
  }
}

@HiveType(typeId: 4)
class WeatherValues extends HiveObject {
  @HiveField(0)
  final double precipitationIntensity;
  
  @HiveField(1)
  final int precipitationType;
  
  @HiveField(2)
  final double windSpeed;
  
  @HiveField(3)
  final double windGust;
  
  @HiveField(4)
  final double windDirection;
  
  @HiveField(5)
  final double temperature;
  
  @HiveField(6)
  final double temperatureApparent;
  
  @HiveField(7)
  final double cloudCover;
  
  @HiveField(8)
  final double? cloudBase;
  
  @HiveField(9)
  final double? cloudCeiling;
  
  @HiveField(10)
  final int weatherCode;

  WeatherValues({
    required this.precipitationIntensity,
    required this.precipitationType,
    required this.windSpeed,
    required this.windGust,
    required this.windDirection,
    required this.temperature,
    required this.temperatureApparent,
    required this.cloudCover,
    this.cloudBase,
    this.cloudCeiling,
    required this.weatherCode,
  });

  factory WeatherValues.fromJson(Map<String, dynamic> json) {
    return WeatherValues(
      precipitationIntensity: (json['precipitationIntensity'] ?? 0).toDouble(),
      precipitationType: json['precipitationType'] ?? 0,
      windSpeed: (json['windSpeed'] ?? 0).toDouble(),
      windGust: (json['windGust'] ?? 0).toDouble(),
      windDirection: (json['windDirection'] ?? 0).toDouble(),
      temperature: (json['temperature'] ?? 0).toDouble(),
      temperatureApparent: (json['temperatureApparent'] ?? 0).toDouble(),
      cloudCover: (json['cloudCover'] ?? 0).toDouble(),
      cloudBase: json['cloudBase']?.toDouble(),
      cloudCeiling: json['cloudCeiling']?.toDouble(),
      weatherCode: json['weatherCode'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'precipitationIntensity': precipitationIntensity,
      'precipitationType': precipitationType,
      'windSpeed': windSpeed,
      'windGust': windGust,
      'windDirection': windDirection,
      'temperature': temperature,
      'temperatureApparent': temperatureApparent,
      'cloudCover': cloudCover,
      'cloudBase': cloudBase,
      'cloudCeiling': cloudCeiling,
      'weatherCode': weatherCode,
    };
  }
}

@HiveType(typeId: 5)
class WeatherWarning extends HiveObject {
  @HiveField(0)
  final int code;
  
  @HiveField(1)
  final String type;
  
  @HiveField(2)
  final String message;
  
  @HiveField(3)
  final Map<String, dynamic> meta;

  WeatherWarning({
    required this.code,
    required this.type,
    required this.message,
    required this.meta,
  });

  factory WeatherWarning.fromJson(Map<String, dynamic> json) {
    return WeatherWarning(
      code: json['code'],
      type: json['type'],
      message: json['message'],
      meta: json['meta'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'type': type,
      'message': message,
      'meta': meta,
    };
  }
}
