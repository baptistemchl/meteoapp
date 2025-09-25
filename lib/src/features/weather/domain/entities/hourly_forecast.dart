class HourlyForecast {
  const HourlyForecast({
    required this.timestamp,
    required this.tempC,
    required this.condition,
  });
  final DateTime timestamp;
  final double tempC;
  final String condition;
}
