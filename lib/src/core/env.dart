enum DataSource { csv, api }

class AppConfig {
  const AppConfig({
    required this.appName,
    required this.dataSource,
    this.baseUrl,
  });

  final String appName;
  final DataSource dataSource;
  final String? baseUrl;
}
