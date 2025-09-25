// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Weather';

  @override
  String get now => 'Now';

  @override
  String get humidity => 'Humidity';

  @override
  String get uvIndex => 'UV Index';

  @override
  String get airQuality => 'Air Quality';

  @override
  String get wind => 'Wind';

  @override
  String get hourlyForecast => 'Hourly forecast';

  @override
  String get feelsLike => 'Feels like';

  @override
  String get cond_cloudy => 'Cloudy';

  @override
  String get cond_rain => 'Rain';

  @override
  String get cond_thunder => 'Thunderstorm';

  @override
  String get today => 'Today';
}
