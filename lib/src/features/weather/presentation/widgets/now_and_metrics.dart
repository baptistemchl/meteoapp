import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:meteo_mc2/l10n/app_localizations.dart';
import 'package:meteo_mc2/src/features/weather/domain/entities/weather_bundle.dart';
import 'glass.dart';

/// Returns an [IconData] representing the given condition string.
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

/// {@template now_and_metrics}
/// # NowAndMetrics
///
/// The "hero card" displayed at the top of the weather screen:
/// - Shows **Today** badge + current temperature + condition icon
/// - Displays a localized condition name (Cloudy → Nuageux, etc.)
/// - Displays the current date
/// - Shows additional weather metrics (humidity, UV index, air quality, wind)
///
/// Wrapped inside a gradient + [Glass] container for a premium, blurred look.
/// {@endtemplate}
class NowAndMetrics extends StatelessWidget {
  const NowAndMetrics({super.key, required this.bundle});

  /// Weather bundle containing current conditions + metrics.
  final WeatherBundle bundle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final now = bundle.now;

    /// Local helper to map raw condition strings into localized equivalents.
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

    // Format the current date using intl, localized to the device locale.
    final dateStr = DateFormat.yMMMEd(
      Localizations.localeOf(context).toLanguageTag(),
    ).format(now.timestamp.toLocal());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Gradient background for the hero section
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
                Theme.of(context).colorScheme.tertiary.withValues(alpha: 0.08),
              ],
            ),
            borderRadius: BorderRadius.circular(32),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Glass(
              radius: 28,
              opacity: .18,
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header row: Today badge + condition icon
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              .withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          l10n.today,
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ),
                      Icon(_conditionIcon(now.condition)),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Big temperature row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        now.tempC.toStringAsFixed(0),
                        style: Theme.of(context)
                            .textTheme
                            .displayLarge
                            ?.copyWith(fontWeight: FontWeight.w700, height: 1),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8, left: 2),
                        child: Text(
                          '°',
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Localized condition text
                  Text(
                    mapCond(now.condition),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Date string
                  Text(
                    dateStr,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.6),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Metrics chips
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      _MetricChip(
                        label: l10n.humidity,
                        value: '${bundle.humidity}%',
                      ),
                      _MetricChip(
                        label: l10n.uvIndex,
                        value: '${bundle.uvIndex}',
                      ),
                      _MetricChip(
                        label: l10n.airQuality,
                        value: '${bundle.aqi}',
                      ),
                      _MetricChip(
                        label: l10n.wind,
                        value: '${bundle.windKmh.toStringAsFixed(0)} km/h',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Section title: Hourly forecast
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              l10n.hourlyForecast,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
      ],
    );
  }
}

/// {@template metric_chip}
/// A small [Chip] widget displaying a single weather metric:
/// e.g. "Humidity: 60%" or "UV Index: 3".
/// {@endtemplate}
class _MetricChip extends StatelessWidget {
  const _MetricChip({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text('$label: $value'),
      side: BorderSide(
        color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
      ),
      backgroundColor:
      Theme.of(context).colorScheme.surface.withValues(alpha: 0.06),
    );
  }
}
