import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meteo_mc2/l10n/app_localizations.dart';
import 'package:meteo_mc2/src/core/env.dart';
import 'package:meteo_mc2/src/features/weather/data/repositories/weather_repository_impl.dart';
import 'package:meteo_mc2/src/features/weather/domain/repositories/weather_repository.dart';
import 'package:meteo_mc2/src/features/weather/presentation/controller/weather_controller.dart';
import 'package:meteo_mc2/src/features/weather/presentation/widgets/weather_body.dart';

/// {@template weather_screen}
/// # WeatherScreen
///
/// Root screen for the Weather feature. This widget is responsible for:
///
/// - **Dependency injection**: selects the right [WeatherRepository]
///   implementation (CSV or API) depending on [AppConfig].
/// - **State management**: overrides the Riverpod [weatherControllerProvider]
///   with a concrete [WeatherController] instance that loads data immediately.
/// - **Composition**: delegates UI rendering to [WeatherBody].
/// - **Internationalization**: ensures [AppLocalizations] is available.
///
/// The screen does not use an AppBar. Safe areas and background images are
/// handled inside [WeatherBody].
/// {@endtemplate}
class WeatherScreen extends ConsumerStatefulWidget {
  const WeatherScreen({super.key, required this.config});

  /// Application configuration used to determine:
  /// - App name
  /// - Data source (CSV or API)
  /// - Base URL (when using API)
  final AppConfig config;

  @override
  ConsumerState<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends ConsumerState<WeatherScreen> {
  @override
  Widget build(BuildContext context) {
    // Ensures localization is accessible in this context.
    final _ = AppLocalizations.of(context)!;

    // Select the repository based on the provided config (CSV or API).
    final WeatherRepository repo = WeatherRepositoryImpl(widget.config);

    return ProviderScope(
      overrides: [
        // Inject a WeatherController bound to the repository.
        // Immediately triggers data loading when the controller is created.
        weatherControllerProvider.overrideWith((ref) {
          final c = WeatherController(repo);
          c.load();
          return c;
        }),
      ],
      child: const Scaffold(
        // No AppBar: all layout and SafeArea handling is done in WeatherBody.
        body: WeatherBody(),
      ),
    );
  }
}
