import 'dart:convert';
import 'dart:math';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart';

Future<void> main() async {
  Future<Response> handler(Request req) async {
    if (req.url.path != 'weather') return Response.notFound('Not found');

    final now = DateTime.now().toUtc();
    final rnd = Random(42);
    final conditions = ['cloudy','rain','thunder'];

    double baseTemp = 16.0 + rnd.nextInt(5);
    final nowJson = {
      'timestamp': now.toIso8601String(),
      'temp_c': baseTemp + rnd.nextDouble(),
      'condition': conditions[rnd.nextInt(conditions.length)],
      'humidity': 55 + rnd.nextInt(40),
      'uv': rnd.nextInt(8),
      'aqi': 25 + rnd.nextInt(70),
      'wind_kmh': 5 + rnd.nextInt(30),
      'feels_like_c': baseTemp + rnd.nextDouble() - 0.7,
    };

    final hourly = <Map<String, dynamic>>[];
    for (int i = 1; i <= 72; i++) {
      final t = now.add(Duration(hours: i));
      hourly.add({
        'timestamp': t.toIso8601String(),
        'temp_c': baseTemp + sin(i / 6) * 3 + rnd.nextDouble(),
        'condition': conditions[rnd.nextInt(conditions.length)],
      });
    }

    final jsonResp = jsonEncode({'now': nowJson, 'hourly': hourly});
    return Response.ok(jsonResp, headers: {'content-type': 'application/json'});
  }

  final server = await serve(handler, '0.0.0.0', 8080);
  print('Mock API running on http://${server.address.host}:${server.port}/weather');
}
