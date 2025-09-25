import '../entities/weather_bundle.dart';

abstract class WeatherRepository {
  Future<WeatherBundle> getBundle();
}
