import 'dart:math' as math;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:meteo_mc2/src/features/weather/domain/entities/hourly_forecast.dart';
import 'package:meteo_mc2/src/features/weather/domain/entities/weather_bundle.dart';
import 'package:meteo_mc2/src/features/weather/domain/repositories/weather_repository.dart';

/// {@template weather_state}
/// Immutable UI state for the Weather screen.
///
/// It contains:
/// - the loaded [WeatherBundle] (current + hourly data),
/// - a `visibleCount` that limits how many hourly items the UI will render,
///   enabling **lazy/paged rendering** (24, then 48, then 72...).
/// {@endtemplate}
class WeatherState {
  const WeatherState({
    required this.bundle,
    required this.visibleCount,
  });

  /// Full weather data (current metrics + the 72-hour list).
  final WeatherBundle bundle;

  /// How many hourly items are currently rendered by the UI.
  final int visibleCount;

  /// Returns a copy with updated fields.
  WeatherState copyWith({WeatherBundle? bundle, int? visibleCount}) =>
      WeatherState(
        bundle: bundle ?? this.bundle,
        visibleCount: visibleCount ?? this.visibleCount,
      );

  /// Hourly items limited to [visibleCount] (defensive clamp + cheap take()).
  List<HourlyForecast> get visibleHourly {
    final int end = math.min(math.max(0, visibleCount), bundle.hourly.length);
    return bundle.hourly.take(end).toList();
  }

  /// Whether there are more items to reveal (for pagination).
  bool get canLoadMore => visibleCount < bundle.hourly.length;
}

/// {@template weather_controller}
/// State controller that:
/// - loads the [WeatherBundle] once,
/// - exposes **incremental paging** via [loadMore] (24 items per page).
///
/// It uses [AsyncValue] to model loading/error/data in a robust way.
/// {@endtemplate}
class WeatherController extends StateNotifier<AsyncValue<WeatherState>> {
  WeatherController(this._repo) : super(const AsyncLoading());

  final WeatherRepository _repo;

  /// Number of items revealed per "page".
  static const int pageSize = 24;

  /// Loads the bundle and exposes the first [pageSize] items.
  Future<void> load() async {
    try {
      final data = await _repo.getBundle();
      state = AsyncData(
        WeatherState(bundle: data, visibleCount: pageSize),
      );
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  /// Increases [visibleCount] by [pageSize] until all items are visible.
  void loadMore() {
    final current = state;
    if (current is AsyncData<WeatherState>) {
      final s = current.value;
      if (!s.canLoadMore) return;

      final int next = math.min(s.visibleCount + pageSize, s.bundle.hourly.length);
      state = AsyncData(s.copyWith(visibleCount: next));
    }
  }
}

/// Provider to be **overridden** in the widget tree with the real repository-bound
/// controller (see `WeatherScreen` for the override).
///
/// Keeping a throwing default makes the dependency explicit: if you forget to
/// override this in the UI, you’ll immediately see an actionable error instead of
/// a silent misconfiguration.
final weatherControllerProvider =
StateNotifierProvider<WeatherController, AsyncValue<WeatherState>>(
      (ref) => throw UnimplementedError(
    'weatherControllerProvider must be overridden in the widget tree with a real WeatherController.',
  ),
);
