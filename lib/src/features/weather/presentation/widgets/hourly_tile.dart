import 'package:flutter/material.dart';
import 'package:meteo_mc2/l10n/app_localizations.dart';
import 'package:meteo_mc2/src/features/weather/domain/entities/hourly_forecast.dart';
import 'glass.dart';

/// Returns an [IconData] representing the weather condition.
/// Extend this mapping if you need additional conditions
/// (e.g., drizzle, snow, fog, etc.).
IconData _conditionIcon(String raw) {
  switch (raw.toLowerCase()) {
    case 'cloudy':
      return Icons.cloud;
    case 'rain':
      return Icons.umbrella;
    case 'thunder':
      return Icons.thunderstorm;
    default:
      return Icons.wb_sunny;
  }
}

/// {@template hourly_tile}
/// # HourlyTile
///
/// A single row representing an hourly weather forecast.
///
/// - Displays the hour (formatted `HH:00`)
/// - Shows an icon based on the condition
/// - Localizes the condition string (e.g., "Cloudy" → "Nuageux")
/// - Displays the temperature in °C
///
/// The row is wrapped in a [Glass] container for a translucent "card-like"
/// effect with rounded corners.
/// {@endtemplate}
class HourlyTile extends StatelessWidget {
  const HourlyTile({super.key, required this.f});

  /// Forecast data for this specific hour.
  final HourlyForecast f;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hh = f.timestamp.toLocal().hour.toString().padLeft(2, '0');

    /// Maps raw condition strings into localized equivalents.
    String mapCond(String raw) {
      switch (raw.toLowerCase()) {
        case 'cloudy':
          return l10n.cond_cloudy;
        case 'rain':
          return l10n.cond_rain;
        case 'thunder':
          return l10n.cond_thunder;
        default:
          return raw;
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Glass(
        opacity: .10,
        radius: 16,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            // Hour text (fixed width for alignment)
            SizedBox(
              width: 54,
              child: Text(
                '$hh:00',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            const SizedBox(width: 8),

            // Condition icon
            Icon(_conditionIcon(f.condition), size: 20),
            const SizedBox(width: 12),

            // Localized condition name
            Expanded(
              child: Text(
                mapCond(f.condition),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            const SizedBox(width: 12),

            // Temperature (°C)
            Text(
              '${f.tempC.toStringAsFixed(1)}°C',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
