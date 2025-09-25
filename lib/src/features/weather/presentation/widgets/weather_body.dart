import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meteo_mc2/src/features/weather/presentation/controller/weather_controller.dart';
import 'hourly_tile.dart';
import 'now_and_metrics.dart';
import 'package:meteo_mc2/src/features/weather/domain/entities/hourly_forecast.dart';

/// Returns the background image asset path based on the current condition.
/// Extend this mapping to support additional weather conditions.
String _backgroundForCondition(String raw) {
  switch (raw.toLowerCase()) {
    case 'cloudy':
      return 'assets/images/cloudy.png';
    case 'rain':
      return 'assets/images/rainy.png';
    case 'thunder':
      return 'assets/images/rainy.png';
    case 'windy':
      return 'assets/images/windy.png';
    case 'sunny':
      return 'assets/images/sunny.png';
    default:
      return 'assets/images/default.png';
  }
}

/// {@template weather_body}
/// # WeatherBody
///
/// Core content of the weather screen:
/// - Displays a **dynamic background** depending on the current condition.
/// - Uses a [CustomScrollView] with slivers for better performance.
/// - Shows the hero card ([NowAndMetrics]) and a **lazy-loaded list** of
///   hourly forecasts ([HourlyTile]).
/// - Implements **infinite scroll pagination** by listening to scroll
///   notifications and triggering [WeatherController.loadMore].
///
/// Wrapped in a [SafeArea] to avoid overlapping with system status/navigation bars.
/// {@endtemplate}
class WeatherBody extends ConsumerWidget {
  const WeatherBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(weatherControllerProvider);

    return state.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (s) {
        final nowCond = s.bundle.now.condition;

        return Stack(
          children: [
            // Background image: full screen, no SafeArea (covers everything).
            Positioned.fill(
              child: Image.asset(
                _backgroundForCondition(nowCond),
                fit: BoxFit.cover,
              ),
            ),

            // Foreground content: wrapped in SafeArea to avoid system UI.
            SafeArea(
              top: true,
              bottom: true,
              left: false,
              right: false,
              child: NotificationListener<ScrollNotification>(
                onNotification: (notif) {
                  // Trigger lazy pagination when close to the bottom.
                  if (notif.metrics.pixels >=
                      notif.metrics.maxScrollExtent - 400) {
                    ref.read(weatherControllerProvider.notifier).loadMore();
                  }
                  return false;
                },
                child: CustomScrollView(
                  slivers: [
                    // Hero card (current conditions + metrics).
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: NowAndMetrics(bundle: s.bundle),
                      ),
                    ),

                    // Hourly forecast list.
                    // Perf optimization: fixed itemExtent + lazy builder.
                    SliverFixedExtentList(
                      itemExtent: 56,
                      delegate: SliverChildBuilderDelegate(
                            (context, index) {
                          final HourlyForecast f = s.visibleHourly[index];
                          return KeyedSubtree(
                            key: ValueKey(f.timestamp),
                            child: HourlyTile(f: f),
                          );
                        },
                        childCount: s.visibleHourly.length,
                      ),
                    ),

                    // "Loading more…" indicator when additional data is being fetched.
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Center(
                          child: s.canLoadMore
                              ? const Text('Loading more…')
                              : const SizedBox.shrink(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
