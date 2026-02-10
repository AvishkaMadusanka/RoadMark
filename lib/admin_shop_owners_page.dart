import 'package:flutter/material.dart';
import 'models/database_helper.dart';
import 'models/shop_owner.dart';

class AdminShopOwnersPage extends StatefulWidget {
  const AdminShopOwnersPage({super.key});

  @override
  State<AdminShopOwnersPage> createState() => _AdminShopOwnersPageState();
}

class _AdminShopOwnersPageState extends State<AdminShopOwnersPage> {
  late Future<List<ShopOwner>> _shopOwnersFuture;
  late DatabaseHelper _db;

  @override
  void initState() {
    super.initState();
    _db = DatabaseHelper();
    _shopOwnersFuture = _db.getAllShopOwners();
  }

    void _refreshShopOwners() {
      setState(() {
        _shopOwnersFuture = _db.getAllShopOwners();
      });
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Shop Owners'),
        centerTitle: true,
        backgroundColor: Colors.orange[700],
         actions: [
           IconButton(
             icon: const Icon(Icons.refresh),
             onPressed: _refreshShopOwners,
             tooltip: 'Refresh',
           ),
         ],
       ),
       floatingActionButton: FloatingActionButton(
         onPressed: () => _showCreateShopOwnerDialog(),
         backgroundColor: Colors.orange,
         child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<ShopOwner>>(
        future: _shopOwnersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.store,
                    size: 80,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No shop owners found',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                   const SizedBox(height: 16),
                   ElevatedButton(
                     onPressed: () => _showCreateShopOwnerDialog(),
                     style: ElevatedButton.styleFrom(
                       backgroundColor: Colors.orange,
                     ),
                     child: const Text('Add Shop Owner'),
                   ),
                ],
              ),
            );
          }

          final shopOwners = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: shopOwners.length,
            itemBuilder: (context, index) {
              final shopOwner = shopOwners[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                elevation: 2,
                child: ExpansionTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.orange[600],
                    child: const Icon(
                      Icons.store,
                      color: Colors.white,
                    ),
                  ),
                  title: Text(
                    shopOwner.shopName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(shopOwner.vehicleCategory),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailRow('ID', shopOwner.id?.toString() ?? 'N/A'),
                          _buildDetailRow('Shop Name', shopOwner.shopName),
                          _buildDetailRow(
                            'Vehicle Category',
                            shopOwner.vehicleCategory,
                          ),
                          _buildDetailRow('Email', shopOwner.email),
                          _buildDetailRow('Phone', shopOwner.phone),
                          if (shopOwner.logoPath != null)
                            _buildDetailRow('Logo Path', shopOwner.logoPath!),
                          if (shopOwner.latitude != null &&
                              shopOwner.longitude != null) ...[
                            _buildDetailRow(
                              'Latitude',
                              shopOwner.latitude!.toStringAsFixed(4),
                            ),
                            _buildDetailRow(
                              'Longitude',
                              shopOwner.longitude!.toStringAsFixed(4),
                            ),
                          ],
                          _buildDetailRow(
                            'Registered Date',
                            '${shopOwner.createdAt.day}/${shopOwner.createdAt.month}/${shopOwner.createdAt.year}',
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton.icon(
                                onPressed: () =>
                                    _showShopOwnerDetails(context, shopOwner),
                                icon: const Icon(Icons.info),
                                 label: const Text('View'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                ),
                              ),
                               ElevatedButton.icon(
                                 onPressed: () =>
                                     _showEditShopOwnerDialog(shopOwner),
                                 icon: const Icon(Icons.edit),
                                 label: const Text('Edit'),
                                 style: ElevatedButton.styleFrom(
                                   backgroundColor: Colors.orange,
                                 ),
                               ),
                              ElevatedButton.icon(
                                onPressed: () => _deleteShopOwner(shopOwner),
                                icon: const Icon(Icons.delete),
                                label: const Text('Delete'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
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
            },
          );
        },
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  void _showShopOwnerDetails(BuildContext context, ShopOwner shopOwner) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Shop Owner Details'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailRow('ID', shopOwner.id?.toString() ?? 'N/A'),
              _buildDetailRow('Shop Name', shopOwner.shopName),
              _buildDetailRow('Vehicle Category', shopOwner.vehicleCategory),
              _buildDetailRow('Email', shopOwner.email),
              _buildDetailRow('Phone', shopOwner.phone),
              if (shopOwner.logoPath != null)
                _buildDetailRow('Logo Path', shopOwner.logoPath!),
              if (shopOwner.latitude != null && shopOwner.longitude != null) ...[
                _buildDetailRow(
                  'Latitude',
                  shopOwner.latitude!.toStringAsFixed(6),
                ),
                _buildDetailRow(
                  'Longitude',
                  shopOwner.longitude!.toStringAsFixed(6),
                ),
              ],
              _buildDetailRow(
                'Registered Date',
                '${shopOwner.createdAt.day}/${shopOwner.createdAt.month}/${shopOwner.createdAt.year} at ${shopOwner.createdAt.hour}:${shopOwner.createdAt.minute}',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteShopOwner(ShopOwner shopOwner) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Shop Owner'),
        content: Text(
          'Are you sure you want to delete ${shopOwner.shopName}?',
        ),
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

    if (confirm != true || !mounted) return;

    try {
      await _db.deleteShopOwner(shopOwner.id!);
      if (!mounted) return;
      _refreshShopOwners();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Shop owner deleted successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error deleting shop owner: $e')),
      );
    }
  }

    void _showCreateShopOwnerDialog() {
      final shopNameController = TextEditingController();
      final vehicleCategoryController = TextEditingController();
      final emailController = TextEditingController();
      final phoneController = TextEditingController();
      final passwordController = TextEditingController();
      final latitudeController = TextEditingController();
      final longitudeController = TextEditingController();

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Add New Shop Owner'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: shopNameController,
                  decoration: const InputDecoration(
                    labelText: 'Shop Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: vehicleCategoryController,
                  decoration: const InputDecoration(
                    labelText: 'Vehicle Category',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: phoneController,
                  decoration: const InputDecoration(
                    labelText: 'Phone',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: passwordController,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                  ),
                  obscureText: true,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: latitudeController,
                  decoration: const InputDecoration(
                    labelText: 'Latitude (optional)',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: longitudeController,
                  decoration: const InputDecoration(
                    labelText: 'Longitude (optional)',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (shopNameController.text.isEmpty ||
                    vehicleCategoryController.text.isEmpty ||
                    emailController.text.isEmpty ||
                    phoneController.text.isEmpty ||
                    passwordController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please fill required fields')),
                  );
                  return;
                }

                try {
                  double? latitude;
                  double? longitude;
                  if (latitudeController.text.isNotEmpty) {
                    latitude = double.parse(latitudeController.text);
                  }
                  if (longitudeController.text.isNotEmpty) {
                    longitude = double.parse(longitudeController.text);
                  }

                  final shopOwner = ShopOwner(
                    shopName: shopNameController.text,
                    vehicleCategory: vehicleCategoryController.text,
                    email: emailController.text,
                    phone: phoneController.text,
                    password: passwordController.text,
                    latitude: latitude,
                    longitude: longitude,
                  );
                  await _db.insertShopOwner(shopOwner);
                  if (!mounted || !context.mounted) return;
                  Navigator.pop(context);
                  _refreshShopOwners();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Shop owner added successfully'),
                      backgroundColor: Colors.green,
                    ),
                  );
                } catch (e) {
                  if (!mounted || !context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
              child: const Text('Add Shop Owner'),
            ),
          ],
        ),
      );
    }

    void _showEditShopOwnerDialog(ShopOwner shopOwner) {
      final shopNameController = TextEditingController(text: shopOwner.shopName);
      final vehicleCategoryController =
          TextEditingController(text: shopOwner.vehicleCategory);
      final emailController = TextEditingController(text: shopOwner.email);
      final phoneController = TextEditingController(text: shopOwner.phone);
      final passwordController = TextEditingController(text: shopOwner.password);
      final latitudeController =
          TextEditingController(text: shopOwner.latitude?.toString() ?? '');
      final longitudeController =
          TextEditingController(text: shopOwner.longitude?.toString() ?? '');

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Edit Shop Owner'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: shopNameController,
                  decoration: const InputDecoration(
                    labelText: 'Shop Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: vehicleCategoryController,
                  decoration: const InputDecoration(
                    labelText: 'Vehicle Category',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: phoneController,
                  decoration: const InputDecoration(
                    labelText: 'Phone',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: passwordController,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                  ),
                  obscureText: true,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: latitudeController,
                  decoration: const InputDecoration(
                    labelText: 'Latitude (optional)',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: longitudeController,
                  decoration: const InputDecoration(
                    labelText: 'Longitude (optional)',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (shopNameController.text.isEmpty ||
                    vehicleCategoryController.text.isEmpty ||
                    emailController.text.isEmpty ||
                    phoneController.text.isEmpty ||
                    passwordController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please fill required fields')),
                  );
                  return;
                }

                try {
                  double? latitude;
                  double? longitude;
                  if (latitudeController.text.isNotEmpty) {
                    latitude = double.parse(latitudeController.text);
                  }
                  if (longitudeController.text.isNotEmpty) {
                    longitude = double.parse(longitudeController.text);
                  }

                  final updatedShopOwner = ShopOwner(
                    id: shopOwner.id,
                    shopName: shopNameController.text,
                    vehicleCategory: vehicleCategoryController.text,
                    email: emailController.text,
                    phone: phoneController.text,
                    password: passwordController.text,
                    latitude: latitude,
                    longitude: longitude,
                    logoPath: shopOwner.logoPath,
                    createdAt: shopOwner.createdAt,
                  );
                  await _db.updateShopOwner(updatedShopOwner);
                  if (!mounted || !context.mounted) return;
                  Navigator.pop(context);
                  _refreshShopOwners();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Shop owner updated successfully'),
                      backgroundColor: Colors.green,
                    ),
                  );
                } catch (e) {
                  if (!mounted || !context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
              child: const Text('Update Shop Owner'),
            ),
          ],
        ),
      );
    }
}
