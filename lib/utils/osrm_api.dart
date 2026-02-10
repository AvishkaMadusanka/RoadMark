import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class OsrmApi {
  /// Returns a list of LatLng points representing the route polyline and the distance in meters.
  static Future<Map<String, dynamic>> getRoute(LatLng start, LatLng end) async {
    final url =
        'http://router.project-osrm.org/route/v1/driving/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?overview=full&geometries=geojson';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final route = data['routes'][0];
      final distance = route['distance'];
      final geometry = route['geometry']['coordinates'] as List;
      final polyline = geometry
          .map<LatLng>((c) => LatLng(c[1] as double, c[0] as double))
          .toList();
      return {'polyline': polyline, 'distance': distance};
    } else {
      throw Exception('Failed to fetch route');
    }
  }
}
