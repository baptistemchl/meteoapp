import 'package:flutter/services.dart' show rootBundle;
import 'package:csv/csv.dart';
import '../../domain/entities/weather_bundle.dart';
import '../models/weather_models.dart';

class WeatherCsvDataSource {
  Future<WeatherBundle> load() async {
    final currentStr = await rootBundle.loadString('assets/data/current.csv');
    final forecastStr = await rootBundle.loadString('assets/data/forecast.csv');

    final currentRows = const CsvToListConverter(shouldParseNumbers: false).convert(currentStr);
    final forecastRows = const CsvToListConverter(shouldParseNumbers: false).convert(forecastStr);

    final nowModel = NowModel.fromCsvRow(currentRows[1]);

    final hourly = <HourlyModel>[];
    for (var i = 1; i < forecastRows.length; i++) {
      hourly.add(HourlyModel.fromCsvRow(forecastRows[i]));
    }

    return WeatherBundle(
      now: nowModel.toEntity(),
      hourly: hourly.map((e) => e.toEntity()).toList(),
    );
  }
}
