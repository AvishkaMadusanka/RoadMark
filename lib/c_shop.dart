import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'c_home.dart';
import 'c_location.dart';
import 'c_profile.dart';
import 'package:geolocator/geolocator.dart';
import 'models/customer.dart';
import 'models/shop_owner.dart';
import 'models/database_helper.dart';

/// USON Browse Categories Design System Colors
class USONBrowseColors {
  static const Color primaryBlue = Color(0xFF1E88E5);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color mediumGray = Color(0xFFE0E0E0);
  static const Color darkGray = Color(0xFF757575);
  static const Color charcoal = Color(0xFF212121);
  static const Color searchGray = Color(0xFFE8E8E8);
  static const Color tabInactive = Color(0xFFEEEEEE);
  static const Color heartRed = Color(0xFFE53935);
}

/// USON Browse Categories Typography
class USONBrowseTypography {
  static const TextStyle pageTitle = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.w600,
    color: USONBrowseColors.charcoal,
  );

  static const TextStyle filterTab = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w500,
    color: USONBrowseColors.charcoal,
  );

  static const TextStyle filterTabActive = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w600,
    color: USONBrowseColors.primaryBlue,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w600,
    color: USONBrowseColors.charcoal,
  );

  static const TextStyle cardSubtitle = TextStyle(
    fontSize: 11.5,
    fontWeight: FontWeight.w400,
    color: USONBrowseColors.darkGray,
  );

  static const TextStyle searchPlaceholder = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: Color(0xFF999999),
  );
}

/// USON Browse Categories Spacing Constants
class USONBrowseSpacing {
  static const double pageHeaderHeight = 56.0;
  static const double searchBarHeight = 48.0;
  static const double filterTabHeight = 56.0;
  static const double gridPadding = 16.0;
  static const double cardSpacing = 12.0;
  static const double bottomNavHeight = 60.0;
  static const double pageHeaderPadding = 14.0;
  static const double searchInputHeight = 44.0;
  static const double cardImageHeight = 100.0;
  static const double wishlistIconSize = 20.0;
  static const double cardBorderRadius = 8.0;
  static const double searchBorderRadius = 8.0;
}

/// USON Browse Shop Item Model
class USONBrowseShopItem {
  final String id;
  final String name;
  final String category;
  final String imageUrl;
  bool isFavorite;

  USONBrowseShopItem({
    required this.id,
    required this.name,
    required this.category,
    required this.imageUrl,
    this.isFavorite = false,
  });
}

/// USON Browse Page Header Widget
class USONBrowsePageHeader extends StatelessWidget {
  final VoidCallback onWishlistPressed;

  const USONBrowsePageHeader({
    super.key,
    required this.onWishlistPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: USONBrowseSpacing.pageHeaderHeight,
      color: USONBrowseColors.white,
      padding: EdgeInsets.symmetric(
        horizontal: USONBrowseSpacing.pageHeaderPadding,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Browse Categories',
            style: USONBrowseTypography.pageTitle,
          ),
          GestureDetector(
            onTap: onWishlistPressed,
            child: Icon(
              Icons.favorite_border,
              color: USONBrowseColors.charcoal,
              size: 26,
            ),
          ),
        ],
      ),
    );
  }
}

/// USON Browse Search Bar Widget
class USONBrowseSearchBar extends StatefulWidget {
  final ValueChanged<String> onSearchChanged;

  const USONBrowseSearchBar({
    super.key,
    required this.onSearchChanged,
  });

  @override
  State<USONBrowseSearchBar> createState() => _USONBrowseSearchBarState();
}

class _USONBrowseSearchBarState extends State<USONBrowseSearchBar> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: USONBrowseSpacing.searchBarHeight,
      color: USONBrowseColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 6.0),
      child: Container(
        decoration: BoxDecoration(
          color: USONBrowseColors.searchGray,
          borderRadius:
              BorderRadius.circular(USONBrowseSpacing.searchBorderRadius),
        ),
        child: TextField(
          controller: _controller,
          onChanged: widget.onSearchChanged,
          decoration: InputDecoration(
            hintText: 'Search store...',
            hintStyle: USONBrowseTypography.searchPlaceholder,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
          ),
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: USONBrowseColors.charcoal,
          ),
        ),
      ),
    );
  }
}

/// USON Browse Filter Tab Widget
class USONBrowseFilterTab extends StatefulWidget {
  final List<String> categories;
  final ValueChanged<String> onCategorySelected;

  const USONBrowseFilterTab({
    super.key,
    required this.categories,
    required this.onCategorySelected,
  });

  @override
  State<USONBrowseFilterTab> createState() => _USONBrowseFilterTabState();
}

class _USONBrowseFilterTabState extends State<USONBrowseFilterTab> {
  late String _selectedCategory;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.categories[0];
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _onCategoryTapped(String category) {
    setState(() {
      _selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: USONBrowseSpacing.filterTabHeight,
      color: USONBrowseColors.white,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: widget.categories.map((category) {
                  final isActive = category == _selectedCategory;
                  return GestureDetector(
                    onTap: () => _onCategoryTapped(category),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14.0,
                        vertical: 12.0,
                      ),
                      child: Text(
                        category,
                        style: isActive
                            ? USONBrowseTypography.filterTabActive
                            : USONBrowseTypography.filterTab,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          Container(
            height: 1,
            color: USONBrowseColors.mediumGray,
          ),
        ],
      ),
    );
  }
}


/// USON Browse Shop Card Widget (Stateless, for ShopOwner)
class USONBrowseShopCard extends StatelessWidget {
  final String shopName;
  final String category;
  final String imageUrl;
  final String? phone;
  final String? email;
  final bool isFavorite;
  final VoidCallback? onFavorite;
  final VoidCallback? onTap;

  const USONBrowseShopCard({
    super.key,
    required this.shopName,
    required this.category,
    required this.imageUrl,
    this.phone,
    this.email,
    this.isFavorite = false,
    this.onFavorite,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(USONBrowseSpacing.cardBorderRadius),
      child: Container(
        decoration: BoxDecoration(
          color: USONBrowseColors.white,
          borderRadius: BorderRadius.circular(USONBrowseSpacing.cardBorderRadius),
          boxShadow: [
            BoxShadow(
              color: USONBrowseColors.charcoal.withValues(alpha: 20),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(USONBrowseSpacing.cardBorderRadius),
                    topRight: Radius.circular(USONBrowseSpacing.cardBorderRadius),
                  ),
                  child: Container(
                    height: USONBrowseSpacing.cardImageHeight,
                    width: double.infinity,
                    color: USONBrowseColors.searchGray,
                    child: imageUrl.isNotEmpty
                        ? (() {
                            if (imageUrl.startsWith('http') || kIsWeb) {
                              return Image.network(
                                imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Center(
                                    child: Icon(
                                      Icons.image_outlined,
                                      color: USONBrowseColors.darkGray,
                                    ),
                                  );
                                },
                              );
                            }

                            return Image.file(
                              File(imageUrl),
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Center(
                                  child: Icon(
                                    Icons.image_outlined,
                                    color: USONBrowseColors.darkGray,
                                  ),
                                );
                              },
                            );
                          })()
                        : Center(
                            child: Icon(
                              Icons.image_outlined,
                              color: USONBrowseColors.darkGray,
                            ),
                          ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: onFavorite,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: USONBrowseColors.white.withValues(alpha: 230),
                      ),
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? USONBrowseColors.heartRed : USONBrowseColors.charcoal,
                        size: USONBrowseSpacing.wishlistIconSize,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    shopName,
                    style: USONBrowseTypography.cardTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    category,
                    style: USONBrowseTypography.cardSubtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (phone != null && phone!.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.phone, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            phone!,
                            style: const TextStyle(fontSize: 12, color: Colors.black87),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (email != null && email!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.email, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            email!,
                            style: const TextStyle(fontSize: 12, color: Colors.black87),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class USONShopDetailScreen extends StatefulWidget {
  final ShopOwner shop;
  final bool allowMessageWithoutBooking;

  const USONShopDetailScreen({
    super.key,
    required this.shop,
    this.allowMessageWithoutBooking = true,
  });

  @override
  State<USONShopDetailScreen> createState() => _USONShopDetailScreenState();
}

class _USONShopDetailScreenState extends State<USONShopDetailScreen> {
  final DatabaseHelper _db = DatabaseHelper();
  Customer? _customer;
  bool _loadingBooking = true;
  bool _isBooked = false;
  int? _bookingId;

  Future<void> _callShopPhone(String phone) async {
    final normalized = phone.trim();
    if (normalized.isEmpty) return;
    final uri = Uri(scheme: 'tel', path: normalized);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  void initState() {
    super.initState();
    _loadBookingStatus();
  }

  Future<void> _loadBookingStatus() async {
    final customers = await _db.getAllCustomers();
    final customer = customers.isNotEmpty ? customers.first : null;
    int? bookingId;
    String? bookingStatus;
    if (customer != null && widget.shop.id != null) {
      final latestBooking = await _db.getLatestBookingForCustomerShop(
        customerId: customer.id!,
        shopId: widget.shop.id!,
      );
      if (latestBooking != null) {
        bookingId = latestBooking[DatabaseHelper.columnId] as int?;
        bookingStatus = latestBooking[DatabaseHelper.columnStatus] as String?;
      }
    }
    if (!mounted) return;
    setState(() {
      _customer = customer;
      _bookingId = bookingId;
      _isBooked = bookingStatus == 'booked';
      _loadingBooking = false;
    });
  }

  Future<void> _bookShop() async {
    if (_customer == null || widget.shop.id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No customer account found to book.')),
      );
      return;
    }
    double? lat = _customer!.latitude;
    double? lng = _customer!.longitude;
    if (lat == null || lng == null) {
      try {
        LocationPermission permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }
        if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
          final position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high,
          );
          lat = position.latitude;
          lng = position.longitude;
          _customer!.latitude = lat;
          _customer!.longitude = lng;
          await _db.updateCustomer(_customer!);
        }
      } catch (_) {
        // ignore location errors; booking can still proceed
      }
    }
    setState(() => _loadingBooking = true);
    final bookingId = await _db.createBooking(
      customerId: _customer!.id!,
      shopId: widget.shop.id!,
      customerLatitude: lat,
      customerLongitude: lng,
    );
    final customerName = '${_customer!.firstName} ${_customer!.lastName}'.trim();
    final locationText = (lat != null && lng != null)
        ? 'Location: ${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)}'
        : 'Location: Not available';
    await _db.insertBookingMessage(
      bookingId: bookingId,
      sender: 'customer',
      message: 'New booking created by $customerName (${_customer!.phone}). $locationText',
    );
    if (!mounted) return;
    setState(() {
      _bookingId = bookingId;
      _isBooked = true;
      _loadingBooking = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Shop booked successfully.')),
    );
  }

  Future<void> _sendMessageToShop() async {
    final message = await showDialog<String>(
      context: context,
      builder: (_) => const _MessageShopDialog(),
    );

    if (!mounted) return;

    final trimmedMessage = message?.trim() ?? '';
    if (trimmedMessage.isEmpty) return;
    if (_customer == null || widget.shop.id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No customer account found to message.')),
      );
      return;
    }

    var bookingId = _bookingId;
    if (bookingId == null) {
      double? lat = _customer!.latitude;
      double? lng = _customer!.longitude;
      if (lat == null || lng == null) {
        try {
          LocationPermission permission = await Geolocator.checkPermission();
          if (permission == LocationPermission.denied) {
            permission = await Geolocator.requestPermission();
          }
          if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
            final position = await Geolocator.getCurrentPosition(
              desiredAccuracy: LocationAccuracy.high,
            );
            lat = position.latitude;
            lng = position.longitude;
            _customer!.latitude = lat;
            _customer!.longitude = lng;
            await _db.updateCustomer(_customer!);
          }
        } catch (_) {
          // ignore location errors; messaging can still proceed
        }
      }
      bookingId = await _db.createBooking(
        customerId: _customer!.id!,
        shopId: widget.shop.id!,
        customerLatitude: lat,
        customerLongitude: lng,
        status: 'message',
      );
      if (!mounted) return;
      setState(() {
        _bookingId = bookingId;
      });
    }

    await _db.insertBookingMessage(
      bookingId: bookingId,
      sender: 'customer',
      message: trimmedMessage,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Message sent to shop.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final logoPath = widget.shop.logoPath ?? '';
    final hasLocation = widget.shop.latitude != null && widget.shop.longitude != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.shop.shopName),
      ),
      backgroundColor: USONBrowseColors.lightGray,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: USONBrowseColors.searchGray,
                borderRadius: BorderRadius.circular(12),
              ),
              child: logoPath.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: (() {
                        if (logoPath.startsWith('http') || kIsWeb) {
                          return Image.network(
                            logoPath,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Icon(Icons.image_outlined, size: 48, color: Colors.grey),
                              );
                            },
                          );
                        }

                        return Image.file(
                          File(logoPath),
                          fit: BoxFit.cover,
                        );
                      })(),
                    )
                  : const Center(
                      child: Icon(Icons.image_outlined, size: 48, color: Colors.grey),
                    ),
            ),
            const SizedBox(height: 16),
            Text(
              widget.shop.shopName,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              widget.shop.vehicleCategory,
              style: USONBrowseTypography.cardSubtitle,
            ),
            const SizedBox(height: 16),
            if (widget.shop.phone.isNotEmpty)
              InkWell(
                onTap: () => _callShopPhone(widget.shop.phone),
                child: _DetailRow(label: 'Phone', value: widget.shop.phone),
              )
            else
              const _DetailRow(label: 'Phone', value: '-'),
            _DetailRow(label: 'Email', value: widget.shop.email),
            if (hasLocation)
              _DetailRow(
                label: 'Location',
                value: '${widget.shop.latitude}, ${widget.shop.longitude}',
              )
            else
              const _DetailRow(label: 'Location', value: '-'),
            const SizedBox(height: 8),
            if (hasLocation)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => USONLocationScreen(selectedShop: widget.shop),
                      ),
                    );
                  },
                  icon: const Icon(Icons.map_outlined),
                  label: const Text('Go to Map'),
                ),
              ),
            const SizedBox(height: 12),
            const SizedBox(height: 8),
            const Text(
              'Booking',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            if (_loadingBooking)
              const Center(child: CircularProgressIndicator())
            else ...[
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _isBooked ? null : _bookShop,
                  icon: const Icon(Icons.event_available),
                  label: Text(_isBooked ? 'Booked' : 'Book Shop'),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Message',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              if (_isBooked || widget.allowMessageWithoutBooking)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _sendMessageToShop,
                    icon: const Icon(Icons.chat_bubble_outline),
                    label: const Text('Message Shop'),
                  ),
                )
              else
                Text(
                  'Book this shop to send a message.',
                  style: USONBrowseTypography.cardSubtitle,
                ),
            ],
            const SizedBox(height: 8),
            _DetailRow(label: 'Active', value: widget.shop.isActive == 1 ? 'Yes' : 'No'),
            _DetailRow(label: 'Favorite', value: widget.shop.isFavorite ? 'Yes' : 'No'),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: Text(value.isNotEmpty ? value : '-'),
          ),
        ],
      ),
    );
  }
}

/// USON Browse Bottom Navigation Widget
class USONBrowseBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onNavItemTapped;

  const USONBrowseBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onNavItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: USONBrowseSpacing.bottomNavHeight,
      decoration: BoxDecoration(
        color: USONBrowseColors.white,
        border: Border(
          top: BorderSide(
            color: USONBrowseColors.mediumGray,
            width: 1,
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
        color: isActive ? USONBrowseColors.primaryBlue : USONBrowseColors.charcoal,
      ),
    );
  }
}

/// USON Browse Categories Screen

class USONBrowseCategoriesScreen extends StatefulWidget {
  final String? initialCategory;
  final bool showFavoritesInitial;

  const USONBrowseCategoriesScreen({
    super.key,
    this.initialCategory,
    this.showFavoritesInitial = false,
  });

  @override
  State<USONBrowseCategoriesScreen> createState() =>
      _USONBrowseCategoriesScreenState();
}

class _USONBrowseCategoriesScreenState extends State<USONBrowseCategoriesScreen> {
  bool _showFavorites = false;

    void _toggleFavorite(ShopOwner shop) {
      setState(() {
        shop.isFavorite = !shop.isFavorite;
      });
    }
  int _selectedNavIndex = 1; // Browse is second item
  String _selectedCategory = 'All';
  String _searchQuery = '';

  final List<String> _categories = [
    'All',
    'Car',
    'Van',
    'Bus',
    'Bike/Motorcycle',
    'Three-Wheeler',
    'Lorry/Truck',
    'SUV',
    'Pickup/Double Cab',
    'Electric Vehicle (EV)',
    'Heavy Vehicle',
  ];

  List<ShopOwner> _allShops = [];
  List<ShopOwner> _filteredShops = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _showFavorites = widget.showFavoritesInitial;
    if (widget.initialCategory != null && _categories.contains(widget.initialCategory)) {
      _selectedCategory = widget.initialCategory!;
    }
    _fetchShopsFromDb();
  }

  Future<void> _fetchShopsFromDb() async {
    if (!mounted) return;
    setState(() {
      _loading = true;
    });
    final db = DatabaseHelper();
    final shops = await db.getAllShopOwners();
    if (!mounted) return;
    _allShops = shops;
    _filteredShops = _buildFilteredShops();
    setState(() {
      _loading = false;
    });
  }

  // Removed _generateShops().

  List<ShopOwner> _buildFilteredShops() {
    return _allShops.where((shop) {
      final shopCategories = shop.vehicleCategory.split(',').map((c) => c.trim().toLowerCase()).toList();
      final matchesCategory = _selectedCategory == 'All' || shopCategories.contains(_selectedCategory.toLowerCase());
      final matchesSearch = shop.shopName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          shopCategories.any((c) => c.contains(_searchQuery.toLowerCase()));
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
      _filteredShops = _buildFilteredShops();
    });
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      _filteredShops = _buildFilteredShops();
    });
  }

  void _handleNavTap(int index) {
    setState(() => _selectedNavIndex = index);
    if (index == 0) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const USONHomeDashboardScreen()),
      );
      return;
    }
    if (index == 2) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const USONLocationScreen()),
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
    final favoriteShops = _allShops.where((shop) => shop.isFavorite == true).toList();
    return Scaffold(
      backgroundColor: USONBrowseColors.lightGray,
      body: Column(
        children: [
          /// Page Header
          USONBrowsePageHeader(
            onWishlistPressed: () {
              setState(() {
                _showFavorites = !_showFavorites;
              });
            },
          ),

          /// Search Bar
          USONBrowseSearchBar(
            onSearchChanged: _onSearchChanged,
          ),

          /// Filter Tabs
          if (!_showFavorites)
            USONBrowseFilterTab(
              categories: _categories,
              onCategorySelected: _onCategorySelected,
            ),

          /// Grid Content
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : (_showFavorites
                    ? (favoriteShops.isEmpty
                        ? Center(
                            child: Text(
                              'No favorites yet',
                              style: USONBrowseTypography.cardTitle,
                            ),
                          )
                        : GridView.builder(
                            padding: const EdgeInsets.all(USONBrowseSpacing.gridPadding),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: USONBrowseSpacing.cardSpacing,
                              mainAxisSpacing: USONBrowseSpacing.cardSpacing,
                              childAspectRatio: 0.85,
                            ),
                            itemCount: favoriteShops.length,
                            itemBuilder: (context, index) {
                              final shop = favoriteShops[index];
                              return USONBrowseShopCard(
                                shopName: shop.shopName,
                                category: shop.vehicleCategory,
                                imageUrl: shop.logoPath ?? '',
                                phone: shop.phone,
                                email: shop.email,
                                isFavorite: shop.isFavorite,
                                onFavorite: () => _toggleFavorite(shop),
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => USONShopDetailScreen(
                                        shop: shop,
                                        allowMessageWithoutBooking: true,
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ))
                    : (_filteredShops.isEmpty
                        ? Center(
                            child: Text(
                              'No shops found',
                              style: USONBrowseTypography.cardTitle,
                            ),
                          )
                        : GridView.builder(
                            padding: const EdgeInsets.all(USONBrowseSpacing.gridPadding),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: USONBrowseSpacing.cardSpacing,
                              mainAxisSpacing: USONBrowseSpacing.cardSpacing,
                              childAspectRatio: 0.85,
                            ),
                            itemCount: _filteredShops.length,
                            itemBuilder: (context, index) {
                              final shop = _filteredShops[index];
                              return USONBrowseShopCard(
                                shopName: shop.shopName,
                                category: shop.vehicleCategory,
                                imageUrl: shop.logoPath ?? '',
                                phone: shop.phone,
                                email: shop.email,
                                isFavorite: shop.isFavorite,
                                onFavorite: () => _toggleFavorite(shop),
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => USONShopDetailScreen(
                                        shop: shop,
                                        allowMessageWithoutBooking: true,
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ))),
          ),
        ],
      ),

      /// Bottom Navigation
      bottomNavigationBar: USONBrowseBottomNav(
        selectedIndex: _selectedNavIndex,
        onNavItemTapped: _handleNavTap,
      ),
    );
  }
}

/// Main App
void main() {
  runApp(MaterialApp(
    home: USONBrowseCategoriesScreen(),
  ));
}

class _MessageShopDialog extends StatefulWidget {
  const _MessageShopDialog();

  @override
  State<_MessageShopDialog> createState() => _MessageShopDialogState();
}

class _MessageShopDialogState extends State<_MessageShopDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Message Shop'),
      content: TextField(
        controller: _controller,
        maxLines: 3,
        decoration: const InputDecoration(hintText: 'Type your message...'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: const Text('Send'),
        ),
      ],
    );
  }
}