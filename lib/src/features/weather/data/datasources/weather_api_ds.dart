import 'package:dio/dio.dart';
import 'package:meteo_mc2/src/features/weather/data/models/weather_models.dart';
import 'package:meteo_mc2/src/features/weather/domain/entities/weather_bundle.dart';

class WeatherApiDataSource {
  WeatherApiDataSource(this._dio, {required this.baseUrl});
  final Dio _dio;
  final String baseUrl;

  Future<WeatherBundle> load() async {
    final resp = await _dio.get('$baseUrl/weather');
    final Map<String, dynamic> data = resp.data as Map<String, dynamic>;

    final now = NowModel.fromJson(data['now'] as Map<String, dynamic>);
    final hourly = (data['hourly'] as List)
        .map((e) => HourlyModel.fromJson(e as Map<String, dynamic>))
        .toList();

    return WeatherBundle(
      now: now.toEntity(),
      hourly: hourly.map((e) => e.toEntity()).toList(),
    );
  }
}
