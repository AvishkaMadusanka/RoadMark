import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart' as ll;
import 'models/shop_owner.dart';
import 'models/database_helper.dart';
import 's_shop.dart';
import 's_location.dart';
import 's_profile.dart';
import 'utils/osrm_api.dart';

class USONHomeScreen extends StatefulWidget {
  const USONHomeScreen({super.key});

  @override
  State<USONHomeScreen> createState() => _USONHomeScreenState();
}

class _USONHomeScreenState extends State<USONHomeScreen> {
  int _currentNavIndex = 0;
  bool isLoading = true;
  ShopOwner? shopOwner;
  late List<Widget> _screens;
  List<Map<String, dynamic>> _bookings = [];

  @override
  void initState() {
    super.initState();
    _loadShopOwnerData();
  }

  Future<void> _loadShopOwnerData() async {
    setState(() => isLoading = true);
    final db = DatabaseHelper();
    final shopOwners = await db.getAllShopOwners();
    final currentShopOwner = shopOwners.isNotEmpty ? shopOwners.first : null;
    final bookings = currentShopOwner?.id != null
        ? await db.getBookingsForShopOwner(currentShopOwner!.id!)
        : <Map<String, dynamic>>[];
    final bookingsWithDistance = _withDistance(bookings, currentShopOwner);
    if (!mounted) return;
    setState(() {
      shopOwner = currentShopOwner;
      _bookings = bookingsWithDistance;
      isLoading = false;
      _initializeScreens();
    });
  }

  List<Map<String, dynamic>> _withDistance(
    List<Map<String, dynamic>> bookings,
    ShopOwner? owner,
  ) {
    if (owner?.latitude == null || owner?.longitude == null) {
      return bookings.map((booking) => Map<String, dynamic>.from(booking)).toList();
    }
    final shopLatLng = ll.LatLng(owner!.latitude!, owner.longitude!);
    final distanceCalc = ll.Distance();
    return bookings.map((booking) {
      final lat = booking['bookingLatitude'] ?? booking['customerLatitude'];
      final lng = booking['bookingLongitude'] ?? booking['customerLongitude'];
      double? distanceKm;
      if (lat is double && lng is double) {
        final meters = distanceCalc.as(
          ll.LengthUnit.Meter,
          shopLatLng,
          ll.LatLng(lat, lng),
        );
        distanceKm = meters / 1000.0;
      }
      return <String, dynamic>{
        ...booking,
        'distanceKm': distanceKm,
      };
    }).toList();
  }

  void _initializeScreens() {
    _screens = [
      _buildHomeContent(),
      SShop(),
      USONLocationScreen(),
      SProfile(),
    ];
  }

  Widget _buildHomeContent() {
    final displayName = shopOwner?.shopName ?? 'Guest';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Welcome, $displayName',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              IconButton(
                tooltip: 'Profile',
                icon: const Icon(Icons.person_outline),
                onPressed: () {
                  setState(() => _currentNavIndex = 3);
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSection(
            title: 'Booking Message',
            itemCount: _bookings.isEmpty ? 1 : _bookings.length,
            itemBuilder: (context, index) => _bookings.isEmpty
                ? _bookingEmptyCard()
                : _bookingCard(_bookings[index]),
            height: 190,
            onSeeAll: () => _openAllBookings('Booking Messages'),
          ),
          const SizedBox(height: 24),
          _buildSection(
            title: 'Distance for Booking',
            itemCount: _bookings.isEmpty ? 1 : _bookings.length,
            itemBuilder: (context, index) => _bookings.isEmpty
                ? _distanceEmptyCard()
                : _distanceCard(_bookings[index]),
            onSeeAll: () => _openAllBookings('Booking Distances'),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Future<void> _openAllBookings(String title) async {
    final shopId = shopOwner?.id;
    if (shopId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No shop account found.')),
      );
      return;
    }
    final db = DatabaseHelper();
    final bookings = await db.getBookingsForShopOwner(shopId);
    final bookingsWithDistance = _withDistance(bookings, shopOwner);
    if (!mounted) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SAllBookingsScreen(
          title: title,
          bookings: bookingsWithDistance,
          onBookingTap: _openCustomerRoute,
          onBookingReply: _replyToBooking,
          onBookingDone: _markBookingDone,
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required int itemCount,
    required Widget Function(BuildContext context, int index) itemBuilder,
    VoidCallback? onSeeAll,
    double height = 96,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextButton(
              onPressed: onSeeAll,
              child: const Text('See All'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: height,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: itemCount,
            itemBuilder: itemBuilder,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
          ),
        ),
      ],
    );
  }

  Widget _distanceCard(Map<String, dynamic> booking) {
    final firstName = booking['customerFirstName'] ?? '';
    final lastName = booking['customerLastName'] ?? '';
    final lat = booking['bookingLatitude'] ?? booking['customerLatitude'];
    final lng = booking['bookingLongitude'] ?? booking['customerLongitude'];

    return InkWell(
      onTap: () => _openCustomerRoute(booking),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 220,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 15),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              '$firstName $lastName',
              style: const TextStyle(fontWeight: FontWeight.w600),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            if (lat != null && lng != null)
              Text(
                'Lat: ${lat.toStringAsFixed(5)}\nLng: ${lng.toStringAsFixed(5)}',
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              )
            else
              const Text(
                'Location not available',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
            const SizedBox(height: 6),
            const Text(
              'Tap to view route',
              style: TextStyle(fontSize: 11, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  Widget _distanceEmptyCard() {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 15),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          'No booking locations yet',
          style: TextStyle(color: Colors.black54),
        ),
      ),
    );
  }

  Widget _bookingCard(Map<String, dynamic> booking) {
    return USONBookingCard(
      booking: booking,
      onTap: () => _openCustomerRoute(booking),
      onDone: () => _markBookingDone(booking),
      onReply: () => _replyToBooking(booking),
    );
  }

  Future<void> _replyToBooking(Map<String, dynamic> booking) async {
    final bookingId = booking['bookingId'] as int?;
    if (bookingId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Booking not found for reply.')),
      );
      return;
    }
    final controller = TextEditingController();
    final shouldSend = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reply to Customer'),
        content: TextField(
          controller: controller,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'Type your reply...'
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Send'),
          ),
        ],
      ),
    );

    final reply = controller.text.trim();
    controller.dispose();

    if (!mounted) return;
    if (shouldSend != true || reply.isEmpty) return;

    final db = DatabaseHelper();
    await db.insertBookingMessage(
      bookingId: bookingId,
      sender: 'shop',
      message: reply,
    );
    await _loadShopOwnerData();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Reply sent.')),
    );
  }

  Future<void> _markBookingDone(Map<String, dynamic> booking) async {
    final bookingId = booking['bookingId'] as int?;
    if (bookingId == null) return;
    final db = DatabaseHelper();
    await db.updateBookingStatus(bookingId: bookingId, status: 'done');
    await _loadShopOwnerData();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Booking marked as done.')),
    );
  }

  Widget _bookingEmptyCard() {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 15),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          'No bookings yet',
          style: TextStyle(color: Colors.black54),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFFF5F5F5),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: IndexedStack(
        index: _currentNavIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.grey[300]!)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 20),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentNavIndex,
          onTap: (index) {
            setState(() => _currentNavIndex = index);
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF6B4FC8),
          unselectedItemColor: Colors.grey[500],
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.storefront_outlined),
              activeIcon: Icon(Icons.storefront),
              label: 'Shop',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.location_on_outlined),
              activeIcon: Icon(Icons.location_on),
              label: 'Location',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Future<bool> _ensureShopLocation() async {
    if (shopOwner?.latitude != null && shopOwner?.longitude != null) {
      return true;
    }
    if (shopOwner?.id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Shop account not found.')),
      );
      return false;
    }
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Location services are disabled.')),
      );
      return false;
    }
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Location permission denied.')),
      );
      return false;
    }
    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    shopOwner!
      ..latitude = position.latitude
      ..longitude = position.longitude;
    await DatabaseHelper().updateShopOwner(shopOwner!);
    if (!mounted) return false;
    setState(() {});
    return true;
  }

  Future<void> _openCustomerRoute(Map<String, dynamic> booking) async {
    final hasLocation = await _ensureShopLocation();
    if (!hasLocation) return;
    final customerLat = (booking['bookingLatitude'] ?? booking['customerLatitude']) as double?;
    final customerLng = (booking['bookingLongitude'] ?? booking['customerLongitude']) as double?;
    if (customerLat == null || customerLng == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Customer location is not available.')),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SBookingRouteScreen(
          shopLatLng: ll.LatLng(shopOwner!.latitude!, shopOwner!.longitude!),
          customerLatLng: ll.LatLng(customerLat, customerLng),
          customerName:
              '${booking['customerFirstName'] ?? ''} ${booking['customerLastName'] ?? ''}'.trim(),
        ),
      ),
    );
  }
}

class USONBookingCard extends StatelessWidget {
  final Map<String, dynamic> booking;
  final VoidCallback? onTap;
  final VoidCallback? onDone;
  final VoidCallback? onReply;
  final double width;

  const USONBookingCard({
    super.key,
    required this.booking,
    this.onTap,
    this.onDone,
    this.onReply,
    this.width = 220,
  });

  @override
  Widget build(BuildContext context) {
    final firstName = booking['customerFirstName'] ?? '';
    final lastName = booking['customerLastName'] ?? '';
    final phone = booking['customerPhone'] ?? '';
    final rawStatus = (booking['status'] ?? 'booked').toString().trim();
    final statusLower = rawStatus.toLowerCase();
    final displayStatus = rawStatus.isEmpty
      ? 'Booked'
      : '${rawStatus[0].toUpperCase()}${rawStatus.substring(1).toLowerCase()}';
    final message = (booking['lastMessage'] ?? '').toString().trim();
    final distanceKm = booking['distanceKm'] as double?;
    final isDone = statusLower == 'done';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: width,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 15),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              '$firstName $lastName',
              style: const TextStyle(fontWeight: FontWeight.w600),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              phone.isNotEmpty ? phone : 'No phone',
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
            const SizedBox(height: 4),
            Text(
              message.isNotEmpty ? message : 'No message yet',
              style: const TextStyle(fontSize: 12, color: Colors.black87),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              distanceKm != null
                  ? 'Distance: ${distanceKm.toStringAsFixed(2)} km'
                  : 'Distance not available',
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
            const SizedBox(height: 4),
            Text(
              'Status: $displayStatus',
              style: const TextStyle(fontSize: 12, color: Colors.black87),
            ),
            if (onReply != null || (onDone != null && !isDone)) ...[
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                children: [
                  if (onReply != null)
                    OutlinedButton(
                      onPressed: onReply,
                      style: OutlinedButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        minimumSize: const Size(64, 32),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      ),
                      child: const Text('Reply'),
                    ),
                  if (onDone != null && !isDone)
                    OutlinedButton(
                      onPressed: onDone,
                      style: OutlinedButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        minimumSize: const Size(64, 32),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      ),
                      child: const Text('Done'),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class SAllBookingsScreen extends StatelessWidget {
  final String title;
  final List<Map<String, dynamic>> bookings;
  final ValueChanged<Map<String, dynamic>> onBookingTap;
  final ValueChanged<Map<String, dynamic>>? onBookingReply;
  final ValueChanged<Map<String, dynamic>>? onBookingDone;

  const SAllBookingsScreen({
    super.key,
    required this.title,
    required this.bookings,
    required this.onBookingTap,
    this.onBookingReply,
    this.onBookingDone,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      backgroundColor: const Color(0xFFF5F5F5),
      body: bookings.isEmpty
          ? const Center(
              child: Text('No bookings available'),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final booking = bookings[index];
                return USONBookingCard(
                  booking: booking,
                  width: double.infinity,
                  onTap: () => onBookingTap(booking),
                  onReply: onBookingReply != null
                      ? () => onBookingReply!(booking)
                      : null,
                  onDone: onBookingDone != null
                      ? () => onBookingDone!(booking)
                      : null,
                );
              },
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemCount: bookings.length,
            ),
    );
  }
}

class SBookingRouteScreen extends StatefulWidget {
  final ll.LatLng shopLatLng;
  final ll.LatLng customerLatLng;
  final String customerName;

  const SBookingRouteScreen({
    super.key,
    required this.shopLatLng,
    required this.customerLatLng,
    required this.customerName,
  });

  @override
  State<SBookingRouteScreen> createState() => _SBookingRouteScreenState();
}

class _SBookingRouteScreenState extends State<SBookingRouteScreen> {
  List<ll.LatLng> _route = [];
  double? _distanceKm;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadRoute();
  }

  Future<void> _loadRoute() async {
    try {
      final result = await OsrmApi.getRoute(widget.shopLatLng, widget.customerLatLng);
      if (!mounted) return;
      setState(() {
        _route = List<ll.LatLng>.from(result['polyline']);
        _distanceKm = result['distance'] / 1000.0;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Failed to fetch route: $e';
      });
    }
  }

  Widget _buildRouteMarker(Color color, IconData icon) {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Route to Customer')),
      body: Column(
        children: [
          if (_error != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(_error!, style: const TextStyle(color: Colors.red)),
            ),
          if (_distanceKm != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Distance to ${widget.customerName}: ${_distanceKm!.toStringAsFixed(2)} km',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          Expanded(
            child: FlutterMap(
              options: MapOptions(
                initialCenter: widget.shopLatLng,
                initialZoom: 13,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.flutter_application_2',
                ),
                if (_route.isNotEmpty)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: _route,
                        color: Colors.blue,
                        strokeWidth: 4,
                      ),
                    ],
                  ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: widget.shopLatLng,
                      width: 42,
                      height: 42,
                      child: _buildRouteMarker(
                        Colors.red,
                        Icons.store_mall_directory,
                      ),
                    ),
                    Marker(
                      point: widget.customerLatLng,
                      width: 42,
                      height: 42,
                      child: _buildRouteMarker(
                        Colors.green,
                        Icons.person_pin_circle,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/*
import 'package:flutter/material.dart';
import 'models/shop_owner.dart';
import 'models/database_helper.dart';
import 's_shop.dart';
import 's_location.dart';
import 's_profile.dart';

// ============================================================================
// COLOR PALETTE
// ============================================================================

class USONHomeColors {
  static const Color primary = Color(0xFF2196F3);
  static const Color primaryDark = Color(0xFF1976D2);
  static const Color background = Color(0xFFF5F5F5);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF000000);
  static const Color textSecondary = Color(0xFF666666);
  static const Color placeholder = Color(0xFFE0E0E0);
  static const Color iconActive = Color(0xFF333333);
  static const Color iconInactive = Color(0xFF999999);
  static const Color link = Color(0xFF2196F3);
  static const Color indicatorActive = Color(0xFF000000);
  static const Color indicatorInactive = Color(0xFFCCCCCC);
  static const Color border = Color(0xFFE0E0E0);
}

// ============================================================================
// TYPOGRAPHY
// ============================================================================

  Widget _buildHomeContent() {
    final displayName = shopOwner?.shopName ?? 'Guest';
    
    return SingleChildScrollView(
      child: Column(
        children: [
          USONHomeHeader(
            title: 'USON',
            greeting: 'Welcome, $displayName',
            onProfileTap: () {
              setState(() => _currentNavIndex = 3);
            },
          ),
          const SizedBox(height: 20),

          // Hero Carousel
          USONHeroCarousel(
            images: List.generate(6, (index) => 'image_$index'),
          ),

          const SizedBox(height: 32),

          // Booking Message Section
          USONHorizontalScrollSection(
            title: 'Booking Message',
            items: List.generate(
              5,
              (index) => USONCircularPlaceholder(
                onTap: () {
                  // Handle tap
                },
              ),
            ),
            onSeeAllTap: () {
              // Handle see all
            },
          ),

          const SizedBox(height: 32),

          // Distance for Booking Section
          USONHorizontalScrollSection(
            title: 'Distance for Booking',
            items: List.generate(
              5,
              (index) => USONSquareCard(
                onTap: () {
                  // Handle tap
                },
              ),
            ),
            onSeeAllTap: () {
              // Handle see all
            },
          ),

          const SizedBox(height: 32),

          // Add more sections as needed
        ],
      ),
    );
  }
  
  @override

          // Booking Message Section
          USONHorizontalScrollSection(
            title: 'Booking Message',
            items: List.generate(
              5,
              (index) => USONCircularPlaceholder(
                onTap: () {
                  // Handle tap
                },
              ),
            ),
            onSeeAllTap: () {
              // Handle see all
            },
          ),

          const SizedBox(height: 32),

          // Distance for Booking Section
          USONHorizontalScrollSection(
            title: 'Distance for Booking',
            items: List.generate(
              5,
              (index) => USONSquareCard(
                onTap: () {
                  // Handle tap
                },
              ),
            ),
            onSeeAllTap: () {
              // Handle see all
            },
          ),

          const SizedBox(height: 32),

          // Add more sections as needed
        ],
      ),
    );
    );
  }
}

// ============================================================================
// HERO CAROUSEL COMPONENT
// ============================================================================
class USONHeroCarousel extends StatefulWidget {
  final List<String> images;
  
  const USONHeroCarousel({
    super.key,
    required this.images,
  });
  
  @override
  State<USONHeroCarousel> createState() => _USONHeroCarouselState();
}

class _USONHeroCarouselState extends State<USONHeroCarousel> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();
  
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() => _currentIndex = index);
            },
            itemCount: widget.images.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    decoration: BoxDecoration(
                      color: USONHomeColors.placeholder,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 26),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    // Placeholder for image - replace with Image.network or Image.asset
                    child: const Center(
                      child: Icon(Icons.image, size: 48, color: Colors.white54),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.images.length,
            (index) => Container(
              width: 7,
              height: 7,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _currentIndex == index
                    ? USONHomeColors.indicatorActive
                    : USONHomeColors.indicatorInactive,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// SECTION HEADER COMPONENT
// ============================================================================

class USONSectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAllTap;
  
  const USONSectionHeader({
    super.key,
    required this.title,
    this.onSeeAllTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: USONHomeTextStyles.sectionTitle),
          if (onSeeAllTap != null)
            GestureDetector(
              onTap: onSeeAllTap,
              child: Text('See All', style: USONHomeTextStyles.seeAllLink),
            ),
        ],
      ),
    );
  }
}

// ============================================================================
// CIRCULAR PLACEHOLDER COMPONENT
// ============================================================================

class USONCircularPlaceholder extends StatelessWidget {
  final double size;
  final VoidCallback? onTap;
  
  const USONCircularPlaceholder({
    super.key,
    this.size = 60,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: USONHomeColors.placeholder,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

// ============================================================================
// SQUARE CARD COMPONENT
// ============================================================================

class USONSquareCard extends StatelessWidget {
  final double size;
  final VoidCallback? onTap;
  
  const USONSquareCard({
    super.key,
    this.size = 110,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: USONHomeColors.placeholder,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}

// ============================================================================
// HORIZONTAL SCROLL SECTION
// ============================================================================

class USONHorizontalScrollSection extends StatelessWidget {
  final String title;
  final List<Widget> items;
  final VoidCallback? onSeeAllTap;
  
  const USONHorizontalScrollSection({
    super.key,
    required this.title,
    required this.items,
    this.onSeeAllTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        USONSectionHeader(
          title: title,
          onSeeAllTap: onSeeAllTap,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: items.isNotEmpty && items[0] is USONCircularPlaceholder ? 70 : 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) => items[index],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// BOTTOM NAVIGATION
// ============================================================================

class USONBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  
  const USONBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: USONHomeColors.border, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 26),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
            isActive: currentIndex == 0,
            onTap: () => onTap(0),
          ),
          _NavItem(
            icon: Icons.calendar_today_outlined,
            activeIcon: Icons.calendar_today,
            isActive: currentIndex == 1,
            onTap: () => onTap(1),
            hasBadge: true,
          ),
          _NavItem(
            icon: Icons.location_on,
            activeIcon: Icons.location_on,
            isActive: currentIndex == 2,
            onTap: () => onTap(2),
          ),
          _NavItem(
            icon: Icons.person,
            activeIcon: Icons.person,
            isActive: currentIndex == 3,
            onTap: () => onTap(3),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final bool isActive;
  final VoidCallback onTap;
  final bool hasBadge;
  
  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.isActive,
    required this.onTap,
    this.hasBadge = false,
  });
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 64,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              isActive ? activeIcon : icon,
              size: 26,
              color: isActive
                  ? USONHomeColors.iconActive
                  : USONHomeColors.iconInactive,
            ),
            if (hasBadge)
              Positioned(
                top: 0,
                right: 12,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// HOME SCREEN
// ============================================================================

class USONHomeScreen extends StatefulWidget {
  const USONHomeScreen({super.key});
  
  @override
  State<USONHomeScreen> createState() => _USONHomeScreenState();
}

class _USONHomeScreenState extends State<USONHomeScreen> {
  int _currentNavIndex = 0;
  ShopOwner? shopOwner;
  bool isLoading = true;
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _loadShopOwnerData();
  }

  Future<void> _loadShopOwnerData() async {
    setState(() => isLoading = true);
    final db = DatabaseHelper();
    final shopOwners = await db.getAllShopOwners();
    setState(() {
      shopOwner = shopOwners.isNotEmpty ? shopOwners.first : null;
      isLoading = false;
      _initializeScreens();
    });
  }

  void _initializeScreens() {
    _screens = [
      _buildHomeContent(),
      SShop(),
      USONLocationScreen(),
      SProfile(),
    ];
  }

  Widget _buildHomeContent() {
    final displayName = shopOwner?.shopName ?? 'Guest';
    
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
                
                // Hero Carousel
                USONHeroCarousel(
                  images: List.generate(6, (index) => 'image_$index'),
                ),
                
                const SizedBox(height: 32),
                
                // Booking Message Section
                USONHorizontalScrollSection(
                  title: 'Booking Message',
                  items: List.generate(
                    5,
                    (index) => USONCircularPlaceholder(
                      onTap: () {
                        // Handle tap
                      },
                    ),
                  ),
                  onSeeAllTap: () {
                    // Handle see all
                  },
                ),
                
                const SizedBox(height: 32),
                
                // Distance for Booking Section
                USONHorizontalScrollSection(
                  title: 'Distance for Booking',
                  items: List.generate(
                    5,
                    (index) => USONSquareCard(
                      onTap: () {
                        // Handle tap
                      },
                    ),
                  ),
                  onSeeAllTap: () {
                    // Handle see all
                  },
                ),
                
                const SizedBox(height: 32),
                
                // Add more sections as needed
              ],
            ),
          ),
        ),
      ],
    );
  }
  
  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: USONHomeColors.background,
        body: Center(child: CircularProgressIndicator()),
      );
    }
    
    return Scaffold(
      backgroundColor: USONHomeColors.background,
      body: IndexedStack(
        index: _currentNavIndex,
        children: _screens,
      ),
      bottomNavigationBar: USONBottomNav(
        currentIndex: _currentNavIndex,
        onTap: (index) {
          setState(() => _currentNavIndex = index);
        },
      ),
    );
  }
}

// ============================================================================
// THEME CONFIGURATION
// ============================================================================

class USONHomeTheme {
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: USONHomeColors.primary,
        surface: USONHomeColors.cardBackground,
      ),
      scaffoldBackgroundColor: USONHomeColors.background,
    );
  }
}

// ============================================================================
// MAIN APP
// ============================================================================

void main() {
  runApp(const USONHomeApp());
}

class USONHomeApp extends StatelessWidget {
  const USONHomeApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'USON Home',
      theme: USONHomeTheme.theme,
      home: const USONHomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
*/
