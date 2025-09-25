import 'weather_now.dart';
import 'hourly_forecast.dart';

class WeatherBundle {
  const WeatherBundle({
    required this.now,
    required this.hourly,
  });

  final WeatherNow now;
  final List<HourlyForecast> hourly;

  int get aqi => now.aqi;
  int get uvIndex => now.uvIndex;
  double get windKmh => now.windKmh;
  int get humidity => now.humidity;
}
