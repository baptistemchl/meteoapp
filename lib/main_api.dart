import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'src/app_root.dart';
import 'src/core/env.dart';

const _baseUrl = String.fromEnvironment('BASE_URL', defaultValue: 'http://localhost:8080');

void main() {
  runApp(
    ProviderScope(
      child: AppRoot(
        config: const AppConfig(
          appName: 'Météo (API)',
          dataSource: DataSource.api,
          baseUrl: _baseUrl,
        ),
      ),
    ),
  );
}
