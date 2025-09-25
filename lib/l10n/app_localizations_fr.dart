// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Météo';

  @override
  String get now => 'Actuellement';

  @override
  String get humidity => 'Humidité';

  @override
  String get uvIndex => 'Indice UV';

  @override
  String get airQuality => 'Qualité de l\'air';

  @override
  String get wind => 'Vent';

  @override
  String get hourlyForecast => 'Prévisions horaires';

  @override
  String get feelsLike => 'Ressenti';

  @override
  String get cond_cloudy => 'Nuageux';

  @override
  String get cond_rain => 'Averses';

  @override
  String get cond_thunder => 'Orageux';

  @override
  String get today => 'Aujourd\'hui';
}
