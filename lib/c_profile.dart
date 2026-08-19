import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'c_edite_profile.dart';
import 'c_edite_mobile.dart';
import 'c_home.dart';
import 'c_location.dart';
import 'c_security.dart';
import 'c_support_center.dart';
import 'c_shop.dart';
import 'sign_in.dart';
import 'login.dart';
import 'models/database_helper.dart';

/// USON Profile Design System Colors
class USONProfileColors {
  static const Color primaryBlue = Color(0xFF1E88E5);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color mediumGray = Color(0xFFE0E0E0);
  static const Color darkGray = Color(0xFF757575);
  static const Color charcoal = Color(0xFF212121);
  static const Color divider = Color(0xFFD0D0D0);
  static const Color danger = Color(0xFFE53935);
  static const Color avatarBg = Color(0xFFF0F0F0);
}

/// USON Profile Typography
class USONProfileTypography {
  static const TextStyle pageTitle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w600,
    color: USONProfileColors.charcoal,
  );

  static const TextStyle menuItemLabel = TextStyle(
    fontSize: 15.5,
    fontWeight: FontWeight.w400,
    color: USONProfileColors.charcoal,
  );

  static const TextStyle menuItemLabelDanger = TextStyle(
    fontSize: 15.5,
    fontWeight: FontWeight.w400,
    color: USONProfileColors.danger,
  );

  static const TextStyle body = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w400,
    color: USONProfileColors.darkGray,
  );
}

/// USON Profile Spacing Constants
class USONProfileSpacing {
  static const double pageTitlePaddingVertical = 20.0;
  static const double pageTitlePaddingHorizontal = 16.0;
  static const double avatarContainerPadding = 24.0;
  static const double avatarSize = 110.0;
  static const double avatarBorderWidth = 3.0;
  static const double dividerMarginVertical = 16.0;
  static const double dividerMarginHorizontal = 16.0;
  static const double menuItemHeight = 56.0;
  static const double menuItemPaddingHorizontal = 16.0;
  static const double menuItemPaddingVertical = 12.0;
  static const double menuItemIconSize = 22.0;
  static const double menuItemIconMargin = 16.0;
  static const double bottomNavHeight = 60.0;
}

/// Profile Menu Item Model
class ProfileMenuItem {
  final String id;
  final String label;
  final IconData icon;
  final Color textColor;
  final VoidCallback onTap;

  ProfileMenuItem({
    required this.id,
    required this.label,
    required this.icon,
    this.textColor = USONProfileColors.charcoal,
    required this.onTap,
  });
}

/// USON Profile Page Title Widget
class USONProfilePageTitle extends StatelessWidget {
  const USONProfilePageTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: USONProfileSpacing.pageTitlePaddingVertical,
        horizontal: USONProfileSpacing.pageTitlePaddingHorizontal,
      ),
      child: Text(
        'Profile',
        style: USONProfileTypography.pageTitle,
      ),
    );
  }
}

/// USON Profile Avatar Widget
class USONProfileAvatar extends StatelessWidget {
  final String? imageUrl;
  final File? imageFile;
  final String initials;

  const USONProfileAvatar({
    super.key,
    this.imageUrl,
    this.imageFile,
    this.initials = 'U',
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(USONProfileSpacing.avatarContainerPadding),
        child: Container(
          width: USONProfileSpacing.avatarSize,
          height: USONProfileSpacing.avatarSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: USONProfileColors.avatarBg,
            border: Border.all(
              color: USONProfileColors.charcoal,
              width: USONProfileSpacing.avatarBorderWidth,
            ),
            boxShadow: [
              BoxShadow(
                color: USONProfileColors.charcoal.withValues(alpha: 20),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: (() {
            if (kIsWeb) {
              if (imageUrl != null) {
                return ClipOval(
                  child: Image.network(
                    imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(
                          Icons.person_outline,
                          size: 50,
                          color: USONProfileColors.darkGray,
                        ),
                      );
                    },
                  ),
                );
              }
              if (imageFile != null) {
                return ClipOval(
                  child: Image.network(
                    imageFile!.path,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(
                          Icons.person_outline,
                          size: 50,
                          color: USONProfileColors.darkGray,
                        ),
                      );
                    },
                  ),
                );
              }
              return Center(
                child: Icon(
                  Icons.person_outline,
                  size: 50,
                  color: USONProfileColors.darkGray,
                ),
              );
            }

            if (imageFile != null) {
              return ClipOval(
                child: Image.file(
                  imageFile!,
                  fit: BoxFit.cover,
                ),
              );
            }

            if (imageUrl != null) {
              return ClipOval(
                child: Image.network(
                  imageUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Icon(
                        Icons.person_outline,
                        size: 50,
                        color: USONProfileColors.darkGray,
                      ),
                    );
                  },
                ),
              );
            }

            return Center(
              child: Icon(
                Icons.person_outline,
                size: 50,
                color: USONProfileColors.darkGray,
              ),
            );
          })(),
        ),
      ),
    );
  }
}

/// USON Profile Divider Widget
class USONProfileDivider extends StatelessWidget {
  const USONProfileDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: USONProfileSpacing.dividerMarginVertical,
        horizontal: USONProfileSpacing.dividerMarginHorizontal,
      ),
      height: 1,
      color: USONProfileColors.divider,
    );
  }
}

/// USON Profile Menu Item Widget
class USONProfileMenuItemWidget extends StatefulWidget {
  final ProfileMenuItem menuItem;
  final bool isLast;

  const USONProfileMenuItemWidget({
    super.key,
    required this.menuItem,
    this.isLast = false,
  });

  @override
  State<USONProfileMenuItemWidget> createState() =>
      _USONProfileMenuItemWidgetState();
}

class _USONProfileMenuItemWidgetState extends State<USONProfileMenuItemWidget> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.menuItem.onTap,
        child: Container(
          height: USONProfileSpacing.menuItemHeight,
          decoration: BoxDecoration(
            color: _isHovered ? USONProfileColors.lightGray : Colors.transparent,
            border: Border(
              bottom: BorderSide(
                color: widget.isLast
                    ? Colors.transparent
                    : USONProfileColors.lightGray,
                width: 1,
              ),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: USONProfileSpacing.menuItemPaddingHorizontal,
              vertical: USONProfileSpacing.menuItemPaddingVertical,
            ),
            child: Row(
              children: [
                /// Leading Icon
                Icon(
                  widget.menuItem.icon,
                  size: USONProfileSpacing.menuItemIconSize,
                  color: widget.menuItem.textColor,
                ),
                SizedBox(
                  width: USONProfileSpacing.menuItemIconMargin,
                ),

                /// Label
                Expanded(
                  child: Text(
                    widget.menuItem.label,
                    style: widget.menuItem.textColor == USONProfileColors.danger
                        ? USONProfileTypography.menuItemLabelDanger
                        : USONProfileTypography.menuItemLabel,
                  ),
                ),

                /// Trailing Arrow
                Icon(
                  Icons.chevron_right,
                  size: 20,
                  color: USONProfileColors.darkGray,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// USON Profile Menu List Widget
class USONProfileMenuList extends StatelessWidget {
  final List<ProfileMenuItem> menuItems;

  const USONProfileMenuList({
    super.key,
    required this.menuItems,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: menuItems.length,
      itemBuilder: (context, index) {
        return USONProfileMenuItemWidget(
          menuItem: menuItems[index],
          isLast: index == menuItems.length - 1,
        );
      },
    );
  }
}

/// USON Profile Bottom Navigation Widget
class USONProfileBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onNavItemTapped;

  const USONProfileBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onNavItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: USONProfileSpacing.bottomNavHeight,
      decoration: BoxDecoration(
        color: USONProfileColors.white,
        border: Border(
          top: BorderSide(
            color: USONProfileColors.mediumGray,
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
        color: isActive
            ? USONProfileColors.primaryBlue
            : USONProfileColors.charcoal,
      ),
    );
  }
}

/// USON Profile Screen
class USONProfileScreen extends StatefulWidget {
  const USONProfileScreen({super.key});

  @override
  State<USONProfileScreen> createState() => _USONProfileScreenState();
}

class _ProfileImageState {
  String? imageUrl;
  File? imageFile;
  String initials = 'U';
}

class _USONProfileScreenState extends State<USONProfileScreen> {
  int _selectedNavIndex = 3; // Profile is fourth item
  late List<ProfileMenuItem> _menuItems;
  final _profileImage = _ProfileImageState();
  final DatabaseHelper _db = DatabaseHelper();

  @override
  void initState() {
    super.initState();
    _initializeMenuItems();
    _loadProfileImage();
  }

  Future<void> _loadProfileImage() async {
    final customers = await _db.getAllCustomers();
    if (!mounted) return;
    if (customers.isEmpty) return;
    final customer = customers.first;
    setState(() {
      _profileImage.imageFile = customer.profileImagePath != null
          ? File(customer.profileImagePath!)
          : null;
    });
  }

  void _initializeMenuItems() {
    _menuItems = [
      ProfileMenuItem(
        id: 'edit_mobile',
        label: 'Edit mobile',
        icon: Icons.person_outline,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const USONEditMobileScreen()),
          );
        },
      ),
      ProfileMenuItem(
        id: 'security',
        label: 'Security',
        icon: Icons.security_outlined,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const USONSecurityScreen()),
          );
        },
      ),
      ProfileMenuItem(
        id: 'address',
        label: 'Address',
        icon: Icons.location_on_outlined,
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Address selected')),
          );
        },
      ),
      ProfileMenuItem(
        id: 'help_center',
        label: 'Help Center',
        icon: Icons.help_outline,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const USONSupportCenterScreen()),
          );
        },
      ),
      ProfileMenuItem(
        id: 'delete_account',
        label: 'Delete Account',
        icon: Icons.delete_outline,
        onTap: () {
          _handleDeleteAccount();
        },
      ),
      ProfileMenuItem(
        id: 'logout',
        label: 'Logout',
        icon: Icons.logout_outlined,
        textColor: USONProfileColors.danger,
        onTap: () {
          _showLogoutConfirmation();
        },
      ),
    ];
  }

  void _showLogoutConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const USONLoginScreen()),
                (route) => false,
              );
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Future<void> _handleProfileImageTap() async {
    await showUSONUploadImageModal(
      context: context,
      onImageSelected: (result) {
        setState(() {
          _profileImage.imageFile = result.imageFile;
          _profileImage.imageUrl = null;
        });
        _saveProfileImage(result.imageFile);
      },
    );
  }

  Future<void> _saveProfileImage(File? file) async {
    if (file == null) return;
    final customers = await _db.getAllCustomers();
    if (customers.isEmpty) return;
    final customer = customers.first;
    customer.profileImagePath = file.path;
    await _db.updateCustomer(customer);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile photo saved')),
    );
  }

  Future<void> _handleDeleteAccount() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text('This will permanently delete your account. Continue?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    final db = DatabaseHelper();
    final customers = await db.getAllCustomers();
    if (!mounted) return;

    if (customers.isEmpty || customers.first.id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No account found to delete.')),
      );
      return;
    }

    await db.deleteCustomer(customers.first.id!);
    if (!mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const ExampleScreen()),
      (route) => false,
    );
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
    if (index == 2) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const USONLocationScreen()),
      );
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: USONProfileColors.white,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Page Title
                  const USONProfilePageTitle(),

                  /// Avatar Section - Clickable to edit profile
                  GestureDetector(
                    onTap: _handleProfileImageTap,
                    child: USONProfileAvatar(
                      imageUrl: _profileImage.imageUrl,
                      imageFile: _profileImage.imageFile,
                      initials: _profileImage.initials,
                    ),
                  ),

                  /// Divider
                  const USONProfileDivider(),

                  /// Menu List
                  USONProfileMenuList(
                    menuItems: _menuItems,
                  ),

                  /// Bottom padding to prevent overlap with nav
                  SizedBox(
                    height: USONProfileSpacing.bottomNavHeight + 20,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      /// Bottom Navigation
      bottomNavigationBar: USONProfileBottomNav(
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
      title: 'USON Profile',
      theme: ThemeData(
        primaryColor: USONProfileColors.primaryBlue,
        useMaterial3: true,
        scaffoldBackgroundColor: USONProfileColors.white,
      ),
      home: const USONProfileScreen(),
    );
  }
}