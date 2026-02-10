import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart' as ll;

class USONLocationPickerScreen extends StatefulWidget {
  final ll.LatLng? initialLocation;

  const USONLocationPickerScreen({
    super.key,
    this.initialLocation,
  });

  @override
  State<USONLocationPickerScreen> createState() => _USONLocationPickerScreenState();
}

class _USONLocationPickerScreenState extends State<USONLocationPickerScreen> {
  ll.LatLng? _selected;
  ll.LatLng? _current;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _bootstrapLocation();
  }

  Future<void> _bootstrapLocation() async {
    if (widget.initialLocation != null) {
      setState(() {
        _selected = widget.initialLocation;
        _current = widget.initialLocation;
        _loading = false;
      });
      return;
    }

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever || permission == LocationPermission.denied) {
        setState(() {
          _current = const ll.LatLng(7.8731, 80.7718);
          _loading = false;
          _error = 'Location permission denied. Using default location.';
        });
        return;
      }
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      setState(() {
        _current = ll.LatLng(position.latitude, position.longitude);
        _selected = _current;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _current = const ll.LatLng(7.8731, 80.7718);
        _loading = false;
        _error = 'Failed to get location. Using default location.';
      });
    }
  }

  void _onMapTap(ll.LatLng point) {
    setState(() {
      _selected = point;
    });
  }

  Future<void> _useCurrentLocation() async {
    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      setState(() {
        _selected = ll.LatLng(position.latitude, position.longitude);
        _current = _selected;
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to fetch current location.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pick Location'),
        actions: [
          TextButton(
            onPressed: _selected == null
                ? null
                : () {
                    Navigator.of(context).pop(_selected);
                  },
            child: const Text('Confirm'),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      _error!,
                      style: const TextStyle(color: Colors.redAccent),
                    ),
                  ),
                Expanded(
                  child: FlutterMap(
                    options: MapOptions(
                      initialCenter: _current ?? const ll.LatLng(7.8731, 80.7718),
                      initialZoom: 13,
                      onTap: (_, point) => _onMapTap(point),
                    ),
                    children: [
                      TileLayer(
                        urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'com.example.flutter_application_2',
                      ),
                      if (_selected != null)
                        MarkerLayer(
                          markers: [
                            Marker(
                              point: _selected!,
                              width: 40,
                              height: 40,
                              child: const Icon(
                                Icons.location_on,
                                color: Colors.red,
                                size: 36,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _useCurrentLocation,
                          icon: const Icon(Icons.my_location),
                          label: const Text('Use Current'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _selected == null
                              ? null
                              : () {
                                  Navigator.of(context).pop(_selected);
                                },
                          icon: const Icon(Icons.check),
                          label: const Text('Confirm Location'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
