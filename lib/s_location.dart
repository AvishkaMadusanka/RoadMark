import 'package:flutter/material.dart';
//import 'c_profile.dart';
//import 'c_shop.dart';
import 'models/customer.dart';
import 'models/shop_owner.dart';
import 'dart:math' show cos, sqrt, asin;
import 'models/database_helper.dart';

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
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w600,
          color: USONLocationColors.charcoal,
        ),
      ),
    );
  }
}

/// Location Marker Model
class LocationMarker {
  final String id;
  final String name;
  final Color color;
  final double top; // Percentage from top (for demo)
  final double left; // Percentage from left (for demo)

  LocationMarker({
    required this.id,
    required this.name,
    required this.color,
    required this.top,
    required this.left,
  });
}

/// USON Location Map Container Widget (demo, not a real map)
class USONLocationMapContainer extends StatelessWidget {
  final List<LocationMarker> markers;
  final String mapImageUrl;
  final double? distanceKm;

  const USONLocationMapContainer({
    super.key,
    required this.markers,
    required this.mapImageUrl,
    this.distanceKm,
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
            /// Location Markers (demo: position is not real lat/lng)
            ...markers.map((marker) {
              return Positioned(
                top: 350 * (marker.top / 100),
                left: (MediaQuery.of(context).size.width - 32) * (marker.left / 100),
                child: _DemoMarkerWidget(marker: marker),
              );
            }),
            if (distanceKm != null)
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 230),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: USONLocationColors.mediumGray),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 20),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    'Distance: ${distanceKm!.toStringAsFixed(2)} km',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DemoMarkerWidget extends StatelessWidget {
  final LocationMarker marker;
  const _DemoMarkerWidget({required this.marker});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${marker.name} selected')),
        );
      },
      child: Container(
        width: USONLocationSpacing.markerSize,
        height: USONLocationSpacing.markerSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: marker.color,
          border: Border.all(
            color: USONLocationColors.white,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: USONLocationColors.charcoal.withAlpha(77),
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
          _buildNavItem(icon: Icons.home_outlined, index: 0),
          _buildNavItem(icon: Icons.shopping_bag_outlined, index: 1),
          _buildNavItem(icon: Icons.location_on_outlined, index: 2),
          _buildNavItem(icon: Icons.person_outline, index: 3),
        ],
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required int index}) {
    final isActive = selectedIndex == index;
    return GestureDetector(
      onTap: () => onNavItemTapped(index),
      child: Icon(
        icon,
        size: 26,
        color: isActive ? USONLocationColors.primaryBlue : USONLocationColors.charcoal,
      ),
    );
  }
}

/// USON Location Screen
class USONLocationScreen extends StatefulWidget {
  const USONLocationScreen({super.key});

  @override
  State<USONLocationScreen> createState() => _USONLocationScreenState();
}

class _USONLocationScreenState extends State<USONLocationScreen> {
  List<Customer> customers = [];
  List<Customer> bookedCustomers = [];
  ShopOwner? shopOwner;
  int? selectedCustomerId;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() { isLoading = true; });
    final db = DatabaseHelper();
    // Load all customers
    final loadedCustomers = await db.getAllCustomers();
    // Load the first shop owner (or adjust as needed)
    final loadedShopOwners = await db.getAllShopOwners();
    final currentShopOwner = loadedShopOwners.isNotEmpty ? loadedShopOwners.first : null;
    final bookings = currentShopOwner?.id != null
        ? await db.getBookingsForShopOwner(currentShopOwner!.id!)
        : <Map<String, dynamic>>[];
    final bookedCustomerIds = bookings
        .map((b) => b['customerId'] as int?)
        .whereType<int>()
        .toSet();
    final filteredCustomers = loadedCustomers
        .where((c) => c.id != null && bookedCustomerIds.contains(c.id))
        .toList();
    setState(() {
      customers = loadedCustomers;
      shopOwner = currentShopOwner;
      bookedCustomers = filteredCustomers;
      selectedCustomerId = bookedCustomers.isNotEmpty ? bookedCustomers.first.id : null;
      isLoading = false;
    });
  }

  double? getDistance() {
    if (selectedCustomerId == null || shopOwner == null) return null;
    final shopLat = shopOwner!.latitude;
    final shopLng = shopOwner!.longitude;
    if (shopLat == null || shopLng == null) return null;
    final customer = customers.firstWhereOrNull((c) => c.id == selectedCustomerId);
    if (customer == null) return null;
    final customerLat = customer.latitude;
    final customerLng = customer.longitude;
    if (customerLat == null || customerLng == null) return null;

    const earthRadiusKm = 6371.0;
    final dLat = _degToRad(customerLat - shopLat);
    final dLng = _degToRad(customerLng - shopLng);
    final a =
        _haversine(dLat) + cos(_degToRad(shopLat)) * cos(_degToRad(customerLat)) * _haversine(dLng);
    final c = 2 * asin(sqrt(a));
    return earthRadiusKm * c;
  }

  double _degToRad(double degrees) => degrees * (3.141592653589793 / 180.0);

  double _haversine(double value) => (1 - cos(value)) / 2;

  @override
  Widget build(BuildContext context) {
    // Markers: shop owner and selected customer (from database only)
    List<LocationMarker> markers = [];
    if (shopOwner != null) {
      markers.add(LocationMarker(
        id: 'shop',
        name: shopOwner!.shopName,
        color: USONLocationColors.markerBlue,
        top: 30, // You may want to update this if you add real coordinates
        left: 50,
      ));
    }
    // Customer marker (if selected and exists in DB)
    if (selectedCustomerId != null) {
      final customer = customers.firstWhereOrNull((c) => c.id == selectedCustomerId);
      if (customer != null) {
        markers.add(LocationMarker(
          id: 'customer',
          name: customer.firstName,
          color: USONLocationColors.markerOrange,
          top: 60, // You may want to update this if you add real coordinates
          left: 70,
        ));
      }
    }

    return Scaffold(
      backgroundColor: USONLocationColors.white,
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                /// Page Title
                const USONLocationPageTitle(),

                /// Customer selection dropdown (from DB only)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: bookedCustomers.isEmpty
                      ? const Text('No bookings available yet')
                      : DropdownButton<int>(
                          isExpanded: true,
                          hint: const Text('Select Customer'),
                          value: selectedCustomerId,
                          items: bookedCustomers.map((c) => DropdownMenuItem(
                            value: c.id,
                            child: Text('${c.firstName} ${c.lastName}'),
                          )).toList(),
                          onChanged: (val) {
                            setState(() {
                              selectedCustomerId = val;
                            });
                          },
                        ),
                ),

                /// Map Container (markers from DB only)
                Expanded(
                  child: SingleChildScrollView(
                    child: USONLocationMapContainer(
                      markers: markers,
                      mapImageUrl:
                          'https://via.placeholder.com/400x350?text=Map+View',
                      distanceKm: selectedCustomerId != null ? getDistance() : null,
                    ),
                  ),
                ),

                /// Distance display (only if both selected and in DB)
                if (selectedCustomerId != null && getDistance() != null)
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(
                      'Distance to customer: ${getDistance()!.toStringAsFixed(2)} km',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
              ],
            ),

    );
  }
}

// Extension must be outside of any class
extension FirstWhereOrNullExtension<E> on List<E> {
  E? firstWhereOrNull(bool Function(E) test) {
    for (var element in this) {
      if (test(element)) return element;
    }
    return null;
  }
}

/// Minimal SLocation Widget for navigation from SHome.dart

// SLocation now returns the full-featured USONLocationScreen for navigation
class SLocation extends StatelessWidget {
  const SLocation({super.key});

  @override
  Widget build(BuildContext context) {
    return const USONLocationScreen();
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
