import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as ll;
import 'utils/osrm_api.dart';
import 'c_home.dart';
import 'c_profile.dart';
import 'c_shop.dart';
import 'models/shop_owner.dart';
import 'models/database_helper.dart';
import 'package:geolocator/geolocator.dart';

/// USON Location Design System Colors
class USONLocationColors {
  static const Color primaryBlue = Color(0xFF1E88E5);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color mediumGray = Color(0xFFE0E0E0);
  static const Color darkGray = Color(0xFF757575);
  static const Color charcoal = Color(0xFF212121);
  static const Color bgGray = Color(0xFFF0F0F0);
  static const Color markerOrange = Color(0xFFFF9800);
  static const Color markerRed = Color(0xFFF44336);
  static const Color markerBlue = Color(0xFF2196F3);
  static const Color markerGreen = Color(0xFF4CAF50);
  static const Color markerPink = Color(0xFFE91E63);
}

/// USON Location Typography
class USONLocationTypography {
  static const TextStyle pageTitle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w600,
    color: USONLocationColors.charcoal,
  );

  static const TextStyle body = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: USONLocationColors.darkGray,
  );
}

/// USON Location Spacing Constants
class USONLocationSpacing {
  static const double pageTitlePaddingHorizontal = 16.0;
  static const double pageTitlePaddingVertical = 20.0;
  static const double mapMarginHorizontal = 16.0;
  static const double mapMarginVertical = 16.0;
  static const double mapBorderRadius = 18.0;
  static const double mapBorderWidth = 3.0;
  static const double bottomNavHeight = 60.0;
  static const double bottomNavBorderTopWidth = 1.0;
  static const double markerSize = 32.0;
}

/// Location Marker Model
class LocationMarker {
  final String id;
  final String name;
  final Color color;
  final double top; // Percentage from top
  final double left; // Percentage from left

  LocationMarker({
    required this.id,
    required this.name,
    required this.color,
    required this.top,
    required this.left,
  });
}

/// USON Location Page Title Widget
class USONLocationPageTitle extends StatelessWidget {
  const USONLocationPageTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: USONLocationSpacing.pageTitlePaddingHorizontal,
        vertical: USONLocationSpacing.pageTitlePaddingVertical,
      ),
      child: Text(
        'Location',
        style: USONLocationTypography.pageTitle,
      ),
    );
  }
}

/// USON Location Map Container Widget
class USONLocationMapContainer extends StatelessWidget {
  final List<LocationMarker> markers;
  final String mapImageUrl;

  const USONLocationMapContainer({
    super.key,
    required this.markers,
    required this.mapImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: USONLocationSpacing.mapMarginHorizontal,
        vertical: USONLocationSpacing.mapMarginVertical,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(USONLocationSpacing.mapBorderRadius),
        border: Border.all(
          color: USONLocationColors.charcoal,
          width: USONLocationSpacing.mapBorderWidth,
        ),
        color: USONLocationColors.bgGray,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(
          USONLocationSpacing.mapBorderRadius - 1,
        ),
        child: Stack(
          children: [
            /// Map Image
            Container(
              width: double.infinity,
              height: 350,
              color: USONLocationColors.bgGray,
              child: Image.network(
                mapImageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: USONLocationColors.bgGray,
                    child: Center(
                      child: Icon(
                        Icons.map_outlined,
                        size: 50,
                        color: USONLocationColors.darkGray,
                      ),
                    ),
                  );
                },
              ),
            ),

            /// Location Markers
            ...markers.map((marker) {
              return Positioned(
                top: 350 * (marker.top / 100),
                left: (MediaQuery.of(context).size.width - 32) * (marker.left / 100),
                child: USONLocationMarker(
                  marker: marker,
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

/// USON Location Marker Widget
class USONLocationMarker extends StatefulWidget {
  final LocationMarker marker;

  const USONLocationMarker({
    super.key,
    required this.marker,
  });

  @override
  State<USONLocationMarker> createState() => _USONLocationMarkerState();
}

class _USONLocationMarkerState extends State<USONLocationMarker>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.9, end: 1.1).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
      ),
      child: GestureDetector(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${widget.marker.name} selected')),
          );
        },
        child: Container(
          width: USONLocationSpacing.markerSize,
          height: USONLocationSpacing.markerSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.marker.color,
            border: Border.all(
              color: USONLocationColors.white,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: USONLocationColors.charcoal.withValues(alpha: 77),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: USONLocationColors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// USON Location Bottom Navigation Widget
class USONLocationBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onNavItemTapped;

  const USONLocationBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onNavItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: USONLocationSpacing.bottomNavHeight,
      decoration: BoxDecoration(
        color: USONLocationColors.white,
        border: Border(
          top: BorderSide(
            color: USONLocationColors.mediumGray,
            width: USONLocationSpacing.bottomNavBorderTopWidth,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          /// Home
          _buildNavItem(
            icon: Icons.home_outlined,
            index: 0,
          ),

          /// Orders/Wallet
          _buildNavItem(
            icon: Icons.storefront_outlined,
            index: 1,
          ),

          /// Location
          _buildNavItem(
            icon: Icons.location_on_outlined,
            index: 2,
          ),

          /// Profile
          _buildNavItem(
            icon: Icons.person_outline,
            index: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required int index,
  }) {
    final isActive = selectedIndex == index;
    return GestureDetector(
      onTap: () => onNavItemTapped(index),
      child: Icon(
        icon,
        size: 26,
        color: isActive
            ? USONLocationColors.primaryBlue
            : USONLocationColors.charcoal,
      ),
    );
  }
}

/// USON Location Screen
class USONLocationScreen extends StatefulWidget {
  final ShopOwner? selectedShop;

  const USONLocationScreen({super.key, this.selectedShop});

  @override
  State<USONLocationScreen> createState() => _USONLocationScreenState();
}

class _USONLocationScreenState extends State<USONLocationScreen> {
  int _selectedNavIndex = 2; // Location is third item

  String _selectedVehicleType = 'All';
  final List<String> _vehicleTypes = [
    'All',
    'Car',
    'Bus',
    'Bike/Motorcycle',
    'Three-Wheeler',
    'Lorry/Truck',
    'SUV',
    'Pickup/Double Cab',
    'Electric Vehicle (EV)',
    'Heavy Vehicle',
  ];
  bool _locationEnabled = false;
  ll.LatLng? _currentLatLng;
  bool _loadingShops = false;
  String? _error;
  List<ShopOwner> _shops = [];
  int? _selectedShopIndex;
  List<ll.LatLng> _routePolyline = [];
  double? _routeDistance;

  @override
  void initState() {
    super.initState();
    if (widget.selectedShop != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _enableLocationAndShowShops();
      });
    }
  }

  bool get _isDesktopPlatform {
    if (kIsWeb) return false;
    return Platform.isWindows || Platform.isLinux || Platform.isMacOS;
  }

  Widget _buildUnsupportedMap() {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: USONLocationSpacing.mapMarginHorizontal,
        vertical: USONLocationSpacing.mapMarginVertical,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(USONLocationSpacing.mapBorderRadius),
        border: Border.all(
          color: USONLocationColors.charcoal,
          width: USONLocationSpacing.mapBorderWidth,
        ),
        color: USONLocationColors.bgGray,
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.map_outlined, size: 48, color: USONLocationColors.darkGray),
              SizedBox(height: 12),
              Text(
                'Map is not supported on this desktop platform.',
                textAlign: TextAlign.center,
                style: TextStyle(color: USONLocationColors.darkGray),
              ),
              SizedBox(height: 6),
              Text(
                'Run on Android, iOS, or Web to see the map.',
                textAlign: TextAlign.center,
                style: TextStyle(color: USONLocationColors.darkGray),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMap() {
    if (_isDesktopPlatform) {
      return _buildUnsupportedMap();
    }
    final current = _currentLatLng!;
    final markers = <Marker>[
      Marker(
        point: current,
        width: 42,
        height: 42,
        child: _buildMapMarker(
          color: USONLocationColors.markerBlue,
          icon: Icons.my_location,
        ),
      ),
      ..._shops.asMap().entries.map((entry) {
        final i = entry.key;
        final shop = entry.value;
        return Marker(
          point: ll.LatLng(shop.latitude!, shop.longitude!),
          width: 42,
          height: 42,
          child: GestureDetector(
            onTap: () => _onShopMarkerTap(i),
            child: _buildMapMarker(
              color: _selectedShopIndex == i
                  ? USONLocationColors.markerRed
                  : USONLocationColors.markerGreen,
              icon: Icons.store_mall_directory,
            ),
          ),
        );
      }),
    ];

    final polylines = _routePolyline.isEmpty
        ? const <Polyline>[]
        : [
            Polyline(
              points: _routePolyline,
              color: Colors.blue,
              strokeWidth: 4,
            ),
          ];

    return FlutterMap(
      options: MapOptions(
        initialCenter: current,
        initialZoom: 13,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.flutter_application_2',
        ),
        if (polylines.isNotEmpty) PolylineLayer(polylines: polylines),
        MarkerLayer(markers: markers),
      ],
    );
  }

  Widget _buildMapMarker({
    required Color color,
    required IconData icon,
  }) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 20),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Icon(icon, size: 18, color: Colors.white),
    );
  }

  Future<void> _enableLocationAndShowShops() async {
    setState(() {
      _loadingShops = true;
      _error = null;
    });
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() {
            _error = 'Location permissions are denied.';
            _loadingShops = false;
          });
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        setState(() {
          _error = 'Location permissions are permanently denied.';
          _loadingShops = false;
        });
        return;
      }
      final position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      setState(() {
        _currentLatLng = ll.LatLng(position.latitude, position.longitude);
        _locationEnabled = true;
        _selectedShopIndex = null;
        _routePolyline = [];
        _routeDistance = null;
      });
      // Fetch shops from DB
      final db = DatabaseHelper();
      final List<ShopOwner> shops = await db.getAllShopOwners();
      // Filter by vehicle type if not 'All'
        List<ShopOwner> filteredShops = _selectedVehicleType == 'All'
          ? shops
          : shops.where((s) => s.vehicleCategory.toLowerCase() == _selectedVehicleType.toLowerCase()).toList();
      // Filter and sort by distance
      List<ShopOwner> shopsWithCoords = filteredShops.where((s) => s.latitude != null && s.longitude != null).toList();
      shopsWithCoords.sort((a, b) {
        double da = ll.Distance().as(ll.LengthUnit.Meter, _currentLatLng!, ll.LatLng(a.latitude!, a.longitude!));
        double db = ll.Distance().as(ll.LengthUnit.Meter, _currentLatLng!, ll.LatLng(b.latitude!, b.longitude!));
        return da.compareTo(db);
      });
      setState(() {
        _shops = shopsWithCoords;
        _loadingShops = false;
        if (_selectedShopIndex != null && _selectedShopIndex! >= _shops.length) {
          _selectedShopIndex = null;
          _routePolyline = [];
          _routeDistance = null;
        }
      });
      if (widget.selectedShop?.id != null) {
        final index = _shops.indexWhere((shop) => shop.id == widget.selectedShop!.id);
        if (index != -1) {
          _onShopMarkerTap(index);
        }
      }
    } catch (e) {
      setState(() {
        _error = 'Failed to get location or shops: $e';
        _loadingShops = false;
      });
    }
  }

  void _onShopMarkerTap(int index) async {
    setState(() {
      _selectedShopIndex = index;
      _routePolyline = [];
      _routeDistance = null;
    });
    if (_currentLatLng != null && _shops[index].latitude != null && _shops[index].longitude != null) {
      final shopLatLng = ll.LatLng(_shops[index].latitude!, _shops[index].longitude!);
      try {
        final result = await OsrmApi.getRoute(_currentLatLng!, shopLatLng);
        setState(() {
          _routePolyline = List<ll.LatLng>.from(result['polyline']);
          _routeDistance = result['distance'] / 1000.0; // meters to km
        });
      } catch (e) {
        setState(() {
          _error = 'Failed to fetch route: $e';
        });
      }
    }
  }

  void _handleNavTap(int index) {
    setState(() => _selectedNavIndex = index);
    if (index == 0) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const USONHomeDashboardScreen()),
      );
      return;
    }
    if (index == 1) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const USONBrowseCategoriesScreen()),
      );
      return;
    }
    if (index == 3) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const USONProfileScreen()),
      );
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final ShopOwner? selectedShop = (_selectedShopIndex != null && _selectedShopIndex! < _shops.length)
        ? _shops[_selectedShopIndex!]
        : null;

    return Scaffold(
      backgroundColor: USONLocationColors.white,
      body: Column(
        children: [
          /// Page Title
          const USONLocationPageTitle(),
          // Vehicle Type Dropdown
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              children: [
                const Text('Vehicle Type:', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButton<String>(
                    value: _selectedVehicleType,
                    isExpanded: true,
                    items: _vehicleTypes.map((type) => DropdownMenuItem(
                      value: type,
                      child: Text(type),
                    )).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _selectedVehicleType = value;
                          _selectedShopIndex = null;
                          _routePolyline = [];
                          _routeDistance = null;
                          if (!_locationEnabled) {
                            _shops = [];
                          }
                        });
                        if (_locationEnabled && _currentLatLng != null) {
                          _enableLocationAndShowShops();
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          // Location Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Enable Location',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                TextButton.icon(
                  onPressed: _loadingShops ? null : _enableLocationAndShowShops,
                  icon: const Icon(Icons.refresh, size: 18),
                  label: const Text('Refresh'),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.my_location),
              label: const Text('Enable My Location & Show Nearest Shops'),
              onPressed: _loadingShops ? null : _enableLocationAndShowShops,
              style: ElevatedButton.styleFrom(
                backgroundColor: USONLocationColors.primaryBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ),
          if (_loadingShops) const CircularProgressIndicator(),
          if (_error != null) Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(_error!, style: const TextStyle(color: Colors.red)),
          ),
          if (_routeDistance != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Distance to shop: ${_routeDistance!.toStringAsFixed(2)} km', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          /// Map Container
          Expanded(
            child: _locationEnabled && _currentLatLng != null
                ? _buildMap()
                : Center(child: Text('Enable location to see shops on map.')),
          ),
          if (selectedShop != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: USONLocationColors.lightGray,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: USONLocationColors.mediumGray),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        selectedShop.shopName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        selectedShop.vehicleCategory,
                        style: USONLocationTypography.body,
                      ),
                      const SizedBox(height: 8),
                      if (selectedShop.phone.isNotEmpty)
                        Row(
                          children: [
                            const Icon(Icons.phone, size: 16, color: Colors.grey),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                selectedShop.phone,
                                style: USONLocationTypography.body,
                              ),
                            ),
                          ],
                        ),
                      if (selectedShop.email.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 6.0),
                          child: Row(
                            children: [
                              const Icon(Icons.email, size: 16, color: Colors.grey),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  selectedShop.email,
                                  style: USONLocationTypography.body,
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (_routeDistance != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 6.0),
                          child: Text(
                            'Distance: ${_routeDistance!.toStringAsFixed(2)} km',
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),

      /// Bottom Navigation
      bottomNavigationBar: USONLocationBottomNav(
        selectedIndex: _selectedNavIndex,
        onNavItemTapped: _handleNavTap,
      ),
    );
  }
}

/// Main App
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'USON Location',
      theme: ThemeData(
        primaryColor: USONLocationColors.primaryBlue,
        useMaterial3: true,
        scaffoldBackgroundColor: USONLocationColors.white,
      ),
      home: const USONLocationScreen(),
    );
  }
}
