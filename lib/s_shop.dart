import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 's_home.dart';
import 's_location.dart';
import 'models/shop_owner.dart';
import 'models/database_helper.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auto Shop App',
      theme: ThemeData(
        primarySwatch: Colors.grey,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        fontFamily: 'System',
      ),
      home: const MyShopDetailsPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyShopDetailsPage extends StatefulWidget {
  const MyShopDetailsPage({super.key});

  @override
  State<MyShopDetailsPage> createState() => _MyShopDetailsPageState();
}

class _MyShopDetailsPageState extends State<MyShopDetailsPage> {
  ShopOwner? shopOwner;
  bool isLoading = true;
  int _selectedNavIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadShopOwnerData();
  }

  Future<void> _loadShopOwnerData() async {
    setState(() => isLoading = true);
    final db = DatabaseHelper();
    final shopOwners = await db.getAllShopOwners();
    if (!mounted) return;
    setState(() {
      shopOwner = shopOwners.isNotEmpty ? shopOwners.first : null;
      isLoading = false;
    });
  }

  Widget _buildShopImage() {
    final imagePath = shopOwner?.logoPath ?? shopOwner?.profileImagePath;
    if (imagePath != null && imagePath.isNotEmpty) {
      final isNetwork = imagePath.startsWith('http') || imagePath.startsWith('blob:');

      if (isNetwork) {
        return Image.network(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: Colors.grey[300],
            child: const Center(child: Icon(Icons.store, size: 48, color: Colors.white54)),
          ),
        );
      }

      if (!kIsWeb) {
        final file = File(imagePath);
        if (file.existsSync()) {
          return Image.file(
            file,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: Colors.grey[300],
              child: const Center(child: Icon(Icons.store, size: 48, color: Colors.white54)),
            ),
          );
        }
      }
    }
    // Default placeholder
    return Container(
      color: Colors.grey[300],
      child: const Center(child: Icon(Icons.store, size: 48, color: Colors.white54)),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (shopOwner == null) {
      return Scaffold(
        body: const Center(
          child: Text('No shop data found. Please create a shop profile.'),
        ),
        bottomNavigationBar: CustomBottomNavigation(
          selectedIndex: _selectedNavIndex,
          onTap: (index) {
            if (index == 0) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => USONHomeScreen()),
              );
            } else if (index == 2) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SLocation()),
              );
            } else {
              setState(() {
                _selectedNavIndex = index;
              });
            }
          },
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 84),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Page Title
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Text(
                    'My Shop Details',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ),

                // Shop Logo/Photo (Header Image)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: _buildShopImage(),
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Shop Details (Read-only)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ShopDetailRow(label: 'Shop Name', value: shopOwner!.shopName),
                      const SizedBox(height: 16),
                      _ShopDetailRow(label: 'Vehicle Category', value: shopOwner!.vehicleCategory),
                      const SizedBox(height: 16),
                      _ShopDetailRow(label: 'Phone No', value: shopOwner!.phone),
                      const SizedBox(height: 16),
                      _ShopDetailRow(label: 'Email', value: shopOwner!.email),
                      const SizedBox(height: 16),
                      _ShopDetailRow(
                        label: 'Location',
                        value: (shopOwner!.latitude != null && shopOwner!.longitude != null)
                            ? '${shopOwner!.latitude!.toStringAsFixed(5)}, ${shopOwner!.longitude!.toStringAsFixed(5)}'
                            : '-',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}

// Helper widget for displaying shop details
class _ShopDetailRow extends StatelessWidget {
  final String label;
  final String value;
  const _ShopDetailRow({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
        Expanded(child: Text(value, style: const TextStyle(fontSize: 16))),
      ],
    );
  }
}


class CustomInputField extends StatelessWidget {
  final String label;
  final String placeholder;
  final IconData icon;
  final TextEditingController controller;
  final TextInputType? keyboardType;

  const CustomInputField({
    super.key,
    required this.label,
    required this.placeholder,
    required this.icon,
    required this.controller,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
        ),
        
        const SizedBox(height: 8),
        
        // Input Field
        Container(
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFE8E8E8),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xFF666666),
            ),
            decoration: InputDecoration(
              prefixIcon: Icon(
                icon,
                size: 20,
                color: const Color(0xFF666666),
              ),
              hintText: placeholder,
              hintStyle: const TextStyle(
                fontSize: 14,
                color: Color(0xFF999999),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CustomBottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const CustomBottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: const Color(0xFFE0E0E0),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            icon: Icons.home_outlined,
            index: 0,
            isSelected: selectedIndex == 0,
          ),
          _buildNavItem(
            icon: Icons.assignment_outlined,
            index: 1,
            isSelected: selectedIndex == 1,
          ),
          _buildNavItem(
            icon: Icons.location_on_outlined,
            index: 2,
            isSelected: selectedIndex == 2,
          ),
          _buildNavItem(
            icon: Icons.person_outline,
            index: 3,
            isSelected: selectedIndex == 3,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required int index,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64,
        height: 64,
        child: Center(
          child: Icon(
            icon,
            size: 24,
            color: isSelected ? Colors.black : const Color(0xFF999999),
          ),
        ),
      ),
    );
  }
}

// Add this widget to allow navigation from SHome.dart
class SShop extends StatelessWidget {
  const SShop({super.key});

  @override
  Widget build(BuildContext context) {
    return MyShopDetailsPage();
  }
}