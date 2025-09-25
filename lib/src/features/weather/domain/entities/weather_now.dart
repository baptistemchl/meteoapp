class WeatherNow {
  const WeatherNow({
    required this.timestamp,
    required this.tempC,
    required this.condition,
    required this.humidity,
    required this.uvIndex,
    required this.aqi,
    required this.windKmh,
    required this.feelsLikeC,
  });
  final DateTime timestamp;
  final double tempC;
  final String condition;
  final int humidity;
  final int uvIndex;
  final int aqi;
  final double windKmh;
  final double feelsLikeC;
}
