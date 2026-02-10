import 'dart:io';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'c_location.dart';
import 'c_profile.dart';
import 'c_shop.dart';
import 'models/shop_owner.dart';
import 'models/database_helper.dart';
import 'models/customer.dart';

/// USON Home Dashboard Design System Colors
class USONDashboardColors {
  static const Color primaryBlue = Color(0xFF1E88E5);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color mediumGray = Color(0xFFE0E0E0);
  static const Color darkGray = Color(0xFF757575);
  static const Color charcoal = Color(0xFF212121);
  static const Color subtleGray = Color(0xFFEEEEEE);
  static const Color iconColor = Color(0xFFFFFFFF);
  static const Color placeholderGray = Color(0xFFE8E8E8);
  static const Color cardGray = Color(0xFFF0F0F0);
  static const Color heartRed = Color(0xFFE53935);
}

/// USON Dashboard Typography
class USONDashboardTypography {
  static const TextStyle headerTitle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w600,
    color: USONDashboardColors.white,
  );

  static const TextStyle greeting = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: USONDashboardColors.white,
    height: 1.4,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    color: USONDashboardColors.charcoal,
  );

  static const TextStyle seeAll = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: USONDashboardColors.primaryBlue,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w500,
    color: USONDashboardColors.charcoal,
  );

  static const TextStyle body = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w400,
    color: USONDashboardColors.darkGray,
  );
}

/// USON Dashboard Spacing Constants
class USONDashboardSpacing {
  static const double headerHeight = 100.0;
  static const double headerPadding = 16.0;
  static const double sectionPaddingHorizontal = 16.0;
  static const double sectionMarginVertical = 28.0;
  static const double carouselHeight = 240.0;
  static const double carouselMargin = 16.0;
  static const double carouselBorderRadius = 12.0;
  static const double categoryCardSize = 80.0;
  static const double categoryCardSpacing = 14.0;
  static const double shopCardWidth = 160.0;
  static const double shopCardHeight = 180.0;
  static const double shopCardSpacing = 14.0;
  static const double bottomNavHeight = 60.0;
  static const double bottomNavIconSize = 26.0;
  static const double dotSize = 9.0;
  static const double dotSpacing = 7.0;
}

/// USON Dashboard Models
class ShopItem {
  final String id;
  final String name;
  final String imageUrl;
  bool isFavorite;

  ShopItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.isFavorite = false,
  });
}

class CategoryItem {
  final String id;
  final String label;
  final String? iconUrl;
  final IconData? iconData;

  CategoryItem({
    required this.id,
    required this.label,
    this.iconUrl,
    this.iconData,
  });
}

/// USON Dashboard Header Widget
class USONDashboardHeader extends StatelessWidget {
  final VoidCallback onWishlistPressed;
  final VoidCallback onProfilePressed;
  final String userName;

  const USONDashboardHeader({
    super.key,
    required this.onWishlistPressed,
    required this.onProfilePressed,
    this.userName = 'User',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: USONDashboardColors.primaryBlue,
      padding: const EdgeInsets.symmetric(
        horizontal: USONDashboardSpacing.headerPadding,
        vertical: USONDashboardSpacing.headerPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Title Row with Icons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Home',
                style: USONDashboardTypography.headerTitle,
              ),
              Row(
                children: [
                  /// Wishlist Icon
                  GestureDetector(
                    onTap: onWishlistPressed,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: Icon(
                        Icons.favorite_border,
                        color: USONDashboardColors.iconColor,
                        size: USONDashboardSpacing.bottomNavIconSize,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),

                  /// Profile Icon
                  GestureDetector(
                    onTap: onProfilePressed,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: Icon(
                        Icons.person_outline,
                        color: USONDashboardColors.iconColor,
                        size: USONDashboardSpacing.bottomNavIconSize,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),

          /// Greeting
          Text(
            'Hey $userName,',
            style: USONDashboardTypography.greeting,
          ),
        ],
      ),
    );
  }
}

/// USON Dashboard Carousel Widget
class USONDashboardCarousel extends StatefulWidget {
  final List<String> imageUrls;

  const USONDashboardCarousel({
    super.key,
    required this.imageUrls,
  });

  @override
  State<USONDashboardCarousel> createState() => _USONDashboardCarouselState();
}

class _USONDashboardCarouselState extends State<USONDashboardCarousel> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _pageController.addListener(_onPageChanged);
  }

  @override
  void dispose() {
    _pageController.removeListener(_onPageChanged);
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: USONDashboardSpacing.carouselMargin,
        vertical: 8,
      ),
      child: Column(
        children: [
          /// Carousel
          ClipRRect(
            borderRadius: BorderRadius.circular(
                USONDashboardSpacing.carouselBorderRadius),
            child: Container(
              height: USONDashboardSpacing.carouselHeight,
              color: USONDashboardColors.placeholderGray,
              child: PageView.builder(
                controller: _pageController,
                itemCount: widget.imageUrls.length,
                itemBuilder: (context, index) {
                  return Image.network(
                    widget.imageUrls[index],
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: USONDashboardColors.placeholderGray,
                        child: const Center(
                          child: Icon(Icons.image_outlined),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 12),

          /// Dot Indicators
          SmoothPageIndicator(
            controller: _pageController,
            count: widget.imageUrls.length,
            effect: WormEffect(
              dotWidth: USONDashboardSpacing.dotSize,
              dotHeight: USONDashboardSpacing.dotSize,
              spacing: USONDashboardSpacing.dotSpacing,
              activeDotColor: USONDashboardColors.charcoal,
              dotColor: USONDashboardColors.mediumGray,
            ),
          ),
        ],
      ),
    );
  }
}

/// USON Dashboard Section Header Widget
class USONDashboardSectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onSeeAllPressed;

  const USONDashboardSectionHeader({
    super.key,
    required this.title,
    required this.onSeeAllPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: USONDashboardSpacing.sectionPaddingHorizontal,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: USONDashboardTypography.sectionTitle,
          ),
          GestureDetector(
            onTap: onSeeAllPressed,
            child: Text(
              'See All',
              style: USONDashboardTypography.seeAll,
            ),
          ),
        ],
      ),
    );
  }
}

/// USON Dashboard Category Card Widget
class USONDashboardCategoryCard extends StatelessWidget {
  final CategoryItem item;

  const USONDashboardCategoryCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// Circular Card
        Container(
          width: USONDashboardSpacing.categoryCardSize,
          height: USONDashboardSpacing.categoryCardSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: USONDashboardColors.placeholderGray,
          ),
          child: Center(
            child: item.iconData != null
                ? Icon(
                    item.iconData,
                    size: 34,
                    color: USONDashboardColors.primaryBlue,
                  )
                : ClipOval(
                    child: Image.network(
                      item.iconUrl ?? '',
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.image_outlined);
                      },
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 8),

        /// Label
        SizedBox(
          width: USONDashboardSpacing.categoryCardSize,
          child: Text(
            item.label,
            style: USONDashboardTypography.body,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

/// USON Dashboard Shop Card Widget
class USONDashboardShopCard extends StatefulWidget {
  final ShopItem shop;
  final ValueChanged<bool> onFavoriteChanged;
  final VoidCallback? onTap;

  const USONDashboardShopCard({
    super.key,
    required this.shop,
    required this.onFavoriteChanged,
    this.onTap,
  });

  @override
  State<USONDashboardShopCard> createState() => _USONDashboardShopCardState();
}

class _USONDashboardShopCardState extends State<USONDashboardShopCard> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.shop.isFavorite;
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
      widget.shop.isFavorite = _isFavorite;
      widget.onFavoriteChanged(_isFavorite);
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: USONDashboardSpacing.shopCardWidth,
        decoration: BoxDecoration(
          color: USONDashboardColors.cardGray,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: USONDashboardColors.charcoal.withValues(alpha: 20),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Image Container
            Stack(
              children: [
                /// Image
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
                  child: Container(
                    height: 130,
                    width: double.infinity,
                    color: USONDashboardColors.placeholderGray,
                    child: widget.shop.imageUrl.startsWith('http')
                        ? Image.network(
                            widget.shop.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Center(
                                child: Icon(
                                  Icons.image_outlined,
                                  color: USONDashboardColors.darkGray,
                                ),
                              );
                            },
                          )
                        : Image.file(
                            File(widget.shop.imageUrl),
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Center(
                                child: Icon(
                                  Icons.image_outlined,
                                  color: USONDashboardColors.darkGray,
                                ),
                              );
                            },
                          ),
                  ),
                ),

                /// Wishlist Button
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: _toggleFavorite,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: USONDashboardColors.white.withValues(alpha: 230),
                      ),
                      child: Icon(
                        _isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: _isFavorite
                            ? USONDashboardColors.heartRed
                            : USONDashboardColors.charcoal,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            /// Content
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                widget.shop.name,
                style: USONDashboardTypography.cardTitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// USON Dashboard Bottom Navigation
class USONDashboardBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onNavItemTapped;

  const USONDashboardBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onNavItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: USONDashboardSpacing.bottomNavHeight,
      decoration: BoxDecoration(
        color: USONDashboardColors.white,
        border: Border(
          top: BorderSide(
            color: USONDashboardColors.mediumGray,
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
        size: USONDashboardSpacing.bottomNavIconSize,
        color: isActive
            ? USONDashboardColors.primaryBlue
            : USONDashboardColors.charcoal,
      ),
    );
  }
}

/// USON Home Dashboard Screen
class USONHomeDashboardScreen extends StatefulWidget {
  final String userName;
  static String lastUserName = 'User';

  const USONHomeDashboardScreen({
    super.key,
    this.userName = 'User',
  });

  @override
  State<USONHomeDashboardScreen> createState() =>
      _USONHomeDashboardScreenState();
}

class _USONHomeDashboardScreenState extends State<USONHomeDashboardScreen> {
  String? _customerFirstName;
  bool _showFavorites = false;
  String _selectedCategoryLabel = '';


  Future<void> _loadCustomerFirstName() async {
    // Replace with actual logic to get the current logged-in customer ID/email
    // For demonstration, let's assume you have a method to get the current user's email
    String email = widget.userName; // Using userName as fallback for greeting
    final dbHelper = DatabaseHelper();
    final db = await dbHelper.database;
    final result = await db.query(DatabaseHelper.customerTable, where: 'email = ?', whereArgs: [email]);
    if (result.isNotEmpty) {
      final customer = Customer.fromMap(result.first);
      setState(() {
        _customerFirstName = customer.firstName;
      });
    }
  }

  int _selectedNavIndex = 0;


  final List<String> _carouselImages = [
    'https://via.placeholder.com/400x240?text=Banner+1',
    'https://via.placeholder.com/400x240?text=Banner+2',
    'https://via.placeholder.com/400x240?text=Banner+3',
  ];

  final List<CategoryItem> _categories = [
    CategoryItem(
      id: 'car',
      label: 'Car',
      iconData: Icons.directions_car,
    ),
    CategoryItem(
      id: 'van',
      label: 'Van',
      iconData: Icons.airport_shuttle,
    ),
    CategoryItem(
      id: 'bus',
      label: 'Bus',
      iconData: Icons.directions_bus,
    ),
    CategoryItem(
      id: 'bike',
      label: 'Bike/Motorcycle',
      iconData: Icons.pedal_bike,
    ),
    CategoryItem(
      id: 'three_wheeler',
      label: 'Three-Wheeler',
      iconData: Icons.electric_rickshaw,
    ),
    CategoryItem(
      id: 'lorry',
      label: 'Lorry/Truck',
      iconData: Icons.local_shipping,
    ),
    CategoryItem(
      id: 'suv',
      label: 'SUV',
      iconData: Icons.directions_car_filled,
    ),
    CategoryItem(
      id: 'pickup',
      label: 'Pickup/Double Cab',
      iconData: Icons.directions_car,
    ),
    CategoryItem(
      id: 'ev',
      label: 'Electric Vehicle (EV)',
      iconData: Icons.ev_station,
    ),
    CategoryItem(
      id: 'heavy',
      label: 'Heavy',
      iconData: Icons.fire_truck,
    ),
  ];

  List<ShopItem> _featuredShops = [];
  List<ShopOwner> _featuredShopOwners = [];
  List<ShopItem> _newShops = [];
  List<ShopOwner> _newShopOwners = [];

    // Filtered lists based on favorites toggle
    List<ShopItem> get _filteredFeaturedShops => _showFavorites
      ? _featuredShops.where((shop) => shop.isFavorite).toList()
      : _featuredShops;

    List<ShopItem> get _filteredNewShops => _showFavorites
      ? _newShops.where((shop) => shop.isFavorite).toList()
      : _newShops;

    List<ShopItem> get _favoriteShops {
      final Map<String, ShopItem> unique = {};
      for (final shop in _featuredShops) {
        if (shop.isFavorite) {
          unique[shop.id] = shop;
        }
      }
      for (final shop in _newShops) {
        if (shop.isFavorite) {
          unique[shop.id] = shop;
        }
      }
      return unique.values.toList();
    }

    ShopOwner _resolveShopOwner(String id, ShopItem shop) {
      final match = [..._featuredShopOwners, ..._newShopOwners]
          .where((owner) => owner.id?.toString() == id)
          .toList();
      if (match.isNotEmpty) {
        return match.first;
      }
      return shopOwnerFallback(shop);
    }

  Future<void> _loadFeaturedShops() async {
    final dbHelper = DatabaseHelper();
    final shopOwners = await dbHelper.getAllShopOwners();
    setState(() {
      _featuredShopOwners = shopOwners;
      _featuredShops = shopOwners.map((shop) => ShopItem(
        id: shop.id?.toString() ?? '',
        name: shop.shopName,
        imageUrl: shop.logoPath ?? 'https://via.placeholder.com/160x130',
      )).toList();
    });
  }

  Future<void> _loadNewShops() async {
    final dbHelper = DatabaseHelper();
    final shopOwners = await dbHelper.getAllShopOwners();
    shopOwners.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    setState(() {
      _newShopOwners = shopOwners.take(10).toList();
      _newShops = shopOwners.take(10).map((shop) => ShopItem(
        id: shop.id?.toString() ?? '',
        name: shop.shopName,
        imageUrl: shop.logoPath ?? 'https://via.placeholder.com/160x130',
      )).toList();
    });
  }

  @override
  void initState() {
    super.initState();
    _loadCustomerFirstName();
    _loadFeaturedShops();
    _loadNewShops();
    if (_categories.isNotEmpty) {
      _selectedCategoryLabel = _categories.first.label;
    }
  }

  void _handleNavTap(int index) {
    setState(() => _selectedNavIndex = index);
    if (index == 0) {
      return;
    }

    if (index == 1) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const USONBrowseCategoriesScreen(),
        ),
      );
      return;
    }

    if (index == 2) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const USONLocationScreen(),
        ),
      );
      return;
    }

    if (index == 3) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const USONProfileScreen(),
        ),
      );
      return;
    }

    // Placeholder feedback for unimplemented tabs
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Navigation item $index tapped')),
    );
  }

  void _handleFavoriteChanged(String shopId, bool isFavorite) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFavorite ? 'Added to favorites' : 'Removed from favorites',
        ),
      ),
    );
  }

  ShopOwner shopOwnerFallback(ShopItem shop) {
    return ShopOwner(
      id: int.tryParse(shop.id),
      shopName: shop.name,
      vehicleCategory: '',
      phone: '',
      email: '',
      password: '',
    );
  }

  @override
  Widget build(BuildContext context) {
    final effectiveUserName = _customerFirstName ??
      (widget.userName != 'User'
        ? widget.userName
        : USONHomeDashboardScreen.lastUserName);

    if (effectiveUserName != 'User' &&
      USONHomeDashboardScreen.lastUserName != effectiveUserName) {
      USONHomeDashboardScreen.lastUserName = effectiveUserName;
    }

    return Scaffold(
      backgroundColor: USONDashboardColors.lightGray,
      body: Column(
        children: [
          /// Header
          USONDashboardHeader(
            userName: effectiveUserName,
            onWishlistPressed: () {
              setState(() {
                _showFavorites = !_showFavorites;
              });
            },
            onProfilePressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const USONProfileScreen()),
              );
            },
          ),

          /// Scrollable Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  /// Carousel
                  USONDashboardCarousel(
                    imageUrls: _carouselImages,
                  ),
                  SizedBox(
                    height: USONDashboardSpacing.sectionMarginVertical,
                  ),

                  /// Shop by Category Section
                  if (_showFavorites) ...[
                    USONDashboardSectionHeader(
                      title: 'Favorite Shops',
                      onSeeAllPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const USONBrowseCategoriesScreen(
                              showFavoritesInitial: true,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    if (_favoriteShops.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'No favorite shops yet',
                          style: USONDashboardTypography.body,
                        ),
                      )
                    else
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(
                          horizontal: USONDashboardSpacing.sectionPaddingHorizontal,
                        ),
                        itemCount: _favoriteShops.length,
                        itemBuilder: (context, index) {
                          final shop = _favoriteShops[index];
                          final shopOwner = _resolveShopOwner(shop.id, shop);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: USONDashboardShopCard(
                              shop: shop,
                              onFavoriteChanged: (isFavorite) {
                                _handleFavoriteChanged(shop.id, isFavorite);
                              },
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => USONShopDetailScreen(
                                      shop: shopOwner,
                                      allowMessageWithoutBooking: true,
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    SizedBox(
                      height: USONDashboardSpacing.sectionMarginVertical,
                    ),
                  ] else ...[
                    USONDashboardSectionHeader(
                      title: 'Shop by Category',
                      onSeeAllPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => USONBrowseCategoriesScreen(
                              initialCategory: _selectedCategoryLabel.isNotEmpty
                                  ? _selectedCategoryLabel
                                  : null,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 110,
                      child: ScrollConfiguration(
                        behavior: ScrollConfiguration.of(context).copyWith(
                          dragDevices: {
                            PointerDeviceKind.touch,
                            PointerDeviceKind.mouse,
                            PointerDeviceKind.trackpad,
                          },
                        ),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          primary: false,
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.symmetric(
                            horizontal: USONDashboardSpacing.sectionPaddingHorizontal,
                          ),
                          itemCount: _categories.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.only(
                                right: USONDashboardSpacing.categoryCardSpacing,
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedCategoryLabel = _categories[index].label;
                                  });
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => USONBrowseCategoriesScreen(
                                        initialCategory: _categories[index].label,
                                      ),
                                    ),
                                  );
                                },
                                child: USONDashboardCategoryCard(
                                  item: _categories[index],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                      height: USONDashboardSpacing.sectionMarginVertical,
                    ),
                  ],

                  if (!_showFavorites) ...[
                    /// Featured Shop Section
                    USONDashboardSectionHeader(
                      title: 'Featured Shop',
                      onSeeAllPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const USONBrowseCategoriesScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    if (_filteredFeaturedShops.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'No shops available',
                          style: USONDashboardTypography.body,
                        ),
                      )
                    else
                      SizedBox(
                        height: USONDashboardSpacing.shopCardHeight,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(
                            horizontal: USONDashboardSpacing.sectionPaddingHorizontal,
                          ),
                          itemCount: _filteredFeaturedShops.length,
                          itemBuilder: (context, index) {
                            final shop = _filteredFeaturedShops[index];
                            final shopOwner = _resolveShopOwner(shop.id, shop);
                            return Padding(
                              padding: const EdgeInsets.only(
                                right: USONDashboardSpacing.shopCardSpacing,
                              ),
                              child: USONDashboardShopCard(
                                shop: shop,
                                onFavoriteChanged: (isFavorite) {
                                  _handleFavoriteChanged(
                                    shop.id,
                                    isFavorite,
                                  );
                                },
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => USONShopDetailScreen(
                                        shop: shopOwner,
                                        allowMessageWithoutBooking: true,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ),
                    SizedBox(
                      height: USONDashboardSpacing.sectionMarginVertical,
                    ),

                    /// New Shop Section
                    USONDashboardSectionHeader(
                      title: 'New Shop',
                      onSeeAllPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const USONBrowseCategoriesScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    if (_filteredNewShops.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'No new shops yet',
                          style: USONDashboardTypography.body,
                        ),
                      )
                    else
                      SizedBox(
                        height: USONDashboardSpacing.shopCardHeight,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(
                            horizontal: USONDashboardSpacing.sectionPaddingHorizontal,
                          ),
                          itemCount: _filteredNewShops.length,
                          itemBuilder: (context, index) {
                            final shop = _filteredNewShops[index];
                            final shopOwner = _resolveShopOwner(shop.id, shop);
                            return Padding(
                              padding: const EdgeInsets.only(
                                right: USONDashboardSpacing.shopCardSpacing,
                              ),
                              child: USONDashboardShopCard(
                                shop: shop,
                                onFavoriteChanged: (isFavorite) {
                                  _handleFavoriteChanged(
                                    shop.id,
                                    isFavorite,
                                  );
                                },
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => USONShopDetailScreen(
                                        shop: shopOwner,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                  SizedBox(
                    height: USONDashboardSpacing.bottomNavHeight + 20,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      /// Bottom Navigation
      bottomNavigationBar: USONDashboardBottomNav(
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
      title: 'USON Home Dashboard',
      theme: ThemeData(
        primaryColor: USONDashboardColors.primaryBlue,
        useMaterial3: true,
        scaffoldBackgroundColor: USONDashboardColors.lightGray,
      ),
      home: const USONHomeDashboardScreen(),
    );
  }
}