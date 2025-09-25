import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'src/app_root.dart';
import 'src/core/env.dart';

void main() {
  runApp(
    const ProviderScope(
      child: AppRoot(
        config: AppConfig(
          appName: 'Météo (CSV)',
          dataSource: DataSource.csv,
        ),
      ),
    ),
  );
}
