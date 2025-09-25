
import 'package:dio/dio.dart';
import 'package:meteo_mc2/src/core/env.dart';
import 'package:meteo_mc2/src/features/weather/data/datasources/weather_api_ds.dart';
import 'package:meteo_mc2/src/features/weather/data/datasources/weather_csv_ds.dart';
import 'package:meteo_mc2/src/features/weather/domain/entities/weather_bundle.dart';
import 'package:meteo_mc2/src/features/weather/domain/repositories/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  WeatherRepositoryImpl(this.config);
  final AppConfig config;

  @override
  Future<WeatherBundle> getBundle() {
    switch (config.dataSource) {
      case DataSource.csv:
        return WeatherCsvDataSource().load();
      case DataSource.api:
        final dio = Dio();
        final ds = WeatherApiDataSource(dio, baseUrl: config.baseUrl!);
        return ds.load();
    }
  }
}
