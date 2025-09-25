
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:meteo_mc2/l10n/app_localizations.dart';
import 'package:meteo_mc2/src/core/env.dart';
import 'package:meteo_mc2/src/features/weather/presentation/screens/weather_screen.dart';

class AppRoot extends StatelessWidget {
  const AppRoot({super.key, required this.config});
  final AppConfig config;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: config.appName,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2B3BE0),
      ),
      debugShowCheckedModeBanner: false,

      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: (locales, supported) {
        if (locales != null && locales.isNotEmpty) {
          for (final deviceLocale in locales) {
            final match = supported.firstWhere(
                  (l) => l.languageCode == deviceLocale.languageCode,
              orElse: () => const Locale('en'),
            );
            if (match.languageCode != 'en' || deviceLocale.languageCode == 'en') {
              return match;
            }
          }
        }
        return const Locale('en');
      },
      home: WeatherScreen(config: config),
    );
  }
}
