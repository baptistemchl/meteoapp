

import 'package:meteo_mc2/src/features/weather/domain/entities/hourly_forecast.dart';
import 'package:meteo_mc2/src/features/weather/domain/entities/weather_now.dart';

class NowModel {
  NowModel({
    required this.timestampIso,
    required this.tempC,
    required this.condition,
    required this.humidity,
    required this.uv,
    required this.aqi,
    required this.windKmh,
    required this.feelsLikeC,
  });

  final String timestampIso;
  final double tempC;
  final String condition;
  final int humidity;
  final int uv;
  final int aqi;
  final double windKmh;
  final double feelsLikeC;

  factory NowModel.fromCsvRow(List<dynamic> row) {
    return NowModel(
      timestampIso: row[0] as String,
      tempC: double.parse(row[1] as String),
      condition: row[2] as String,
      humidity: int.parse(row[3] as String),
      uv: int.parse(row[4] as String),
      aqi: int.parse(row[5] as String),
      windKmh: double.parse(row[6] as String),
      feelsLikeC: double.parse(row[7] as String),
    );
  }

  WeatherNow toEntity() => WeatherNow(
    timestamp: DateTime.parse(timestampIso),
    tempC: tempC,
    condition: condition,
    humidity: humidity,
    uvIndex: uv,
    aqi: aqi,
    windKmh: windKmh,
    feelsLikeC: feelsLikeC,
  );

  factory NowModel.fromJson(Map<String, dynamic> json) => NowModel(
    timestampIso: json['timestamp'] as String,
    tempC: (json['temp_c'] as num).toDouble(),
    condition: json['condition'] as String,
    humidity: (json['humidity'] as num).toInt(),
    uv: (json['uv'] as num).toInt(),
    aqi: (json['aqi'] as num).toInt(),
    windKmh: (json['wind_kmh'] as num).toDouble(),
    feelsLikeC: (json['feels_like_c'] as num).toDouble(),
  );
}

class HourlyModel {
  HourlyModel({
    required this.timestampIso,
    required this.tempC,
    required this.condition,
  });

  final String timestampIso;
  final double tempC;
  final String condition;

  factory HourlyModel.fromCsvRow(List<dynamic> row) => HourlyModel(
    timestampIso: row[0] as String,
    tempC: double.parse(row[1] as String),
    condition: row[2] as String,
  );

  HourlyForecast toEntity() => HourlyForecast(
    timestamp: DateTime.parse(timestampIso),
    tempC: tempC,
    condition: condition,
  );

  factory HourlyModel.fromJson(Map<String, dynamic> json) => HourlyModel(
    timestampIso: json['timestamp'] as String,
    tempC: (json['temp_c'] as num).toDouble(),
    condition: json['condition'] as String,
  );
}
