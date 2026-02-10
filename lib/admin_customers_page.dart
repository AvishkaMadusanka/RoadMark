import 'package:flutter/material.dart';
import 'models/database_helper.dart';
import 'models/customer.dart';

class AdminCustomersPage extends StatefulWidget {
  const AdminCustomersPage({super.key});

  @override
  State<AdminCustomersPage> createState() => _AdminCustomersPageState();
}

class _AdminCustomersPageState extends State<AdminCustomersPage> {
  late Future<List<Customer>> _customersFuture;
  late DatabaseHelper _db;

  // For status toggle
  Future<void> _toggleAccountStatus(Customer customer) async {
    try {
      final updated = Customer(
        id: customer.id,
        firstName: customer.firstName,
        lastName: customer.lastName,
        email: customer.email,
        phone: customer.phone,
        password: customer.password,
        createdAt: customer.createdAt,
        isActive: !(customer.isActive ?? true),
      );
      await _db.updateCustomer(updated);
      if (!mounted) return;
      _refreshCustomers();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Account status updated'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  // For password reset
  Future<void> _resetPassword(Customer customer) async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Password'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'New Password'),
          obscureText: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (result != null && result.isNotEmpty) {
      try {
        final updated = Customer(
          id: customer.id,
          firstName: customer.firstName,
          lastName: customer.lastName,
          email: customer.email,
          phone: customer.phone,
          password: result,
          createdAt: customer.createdAt,
          isActive: customer.isActive,
        );
        await _db.updateCustomer(updated);
        if (!mounted) return;
        _refreshCustomers();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Password reset successfully'), backgroundColor: Colors.green),
        );
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _db = DatabaseHelper();
    _customersFuture = _db.getAllCustomers();
  }

    void _refreshCustomers() {
      setState(() {
        _customersFuture = _db.getAllCustomers();
      });
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Customers'),
        centerTitle: true,
        backgroundColor: Colors.green[700],
         actions: [
           IconButton(
             icon: const Icon(Icons.refresh),
             onPressed: _refreshCustomers,
             tooltip: 'Refresh',
           ),
         ],
       ),
       floatingActionButton: FloatingActionButton(
         onPressed: () => _showCreateCustomerDialog(),
         backgroundColor: Colors.green,
         child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<Customer>>(
        future: _customersFuture,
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
                    Icons.person_add_alt,
                    size: 80,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No customers found',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                   const SizedBox(height: 16),
                   ElevatedButton(
                     onPressed: () => _showCreateCustomerDialog(),
                     style: ElevatedButton.styleFrom(
                       backgroundColor: Colors.green,
                     ),
                     child: const Text('Add Customer'),
                   ),
                ],
              ),
            );
          }

          final customers = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: customers.length,
            itemBuilder: (context, index) {
              final customer = customers[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                elevation: 2,
                child: ExpansionTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.green[600],
                    child: Text(
                      customer.firstName[0].toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    '${customer.firstName} ${customer.lastName}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(customer.email),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailRow('ID', customer.id?.toString() ?? 'N/A'),
                          _buildDetailRow('Full Name', '${customer.firstName} ${customer.lastName}'),
                          _buildDetailRow('Email', customer.email),
                          _buildDetailRow('Phone', customer.phone),
                          _buildDetailRow('Status', (customer.isActive ?? true) ? 'Active' : 'Inactive'),
                          _buildDetailRow('Role', 'Customer'),
                          _buildDetailRow(
                            'Joined Date',
                            '${customer.createdAt.day}/${customer.createdAt.month}/${customer.createdAt.year}',
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            alignment: WrapAlignment.center,
                            children: [
                              ElevatedButton.icon(
                                onPressed: () => _showCustomerDetails(context, customer),
                                icon: const Icon(Icons.info),
                                label: const Text('View'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                ),
                              ),
                              ElevatedButton.icon(
                                onPressed: () => _resetPassword(customer),
                                icon: const Icon(Icons.lock_reset),
                                label: const Text('Reset Password'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.purple,
                                ),
                              ),
                              ElevatedButton.icon(
                                onPressed: () => _toggleAccountStatus(customer),
                                icon: Icon((customer.isActive ?? true) ? Icons.block : Icons.check_circle),
                                label: Text((customer.isActive ?? true) ? 'Deactivate' : 'Activate'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: (customer.isActive ?? true) ? Colors.red : Colors.green,
                                ),
                              ),
                              ElevatedButton.icon(
                                onPressed: () => _deleteCustomer(customer),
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

  void _showCustomerDetails(BuildContext context, Customer customer) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Customer Details'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailRow('ID', customer.id?.toString() ?? 'N/A'),
              _buildDetailRow('First Name', customer.firstName),
              _buildDetailRow('Last Name', customer.lastName),
              _buildDetailRow('Email', customer.email),
              _buildDetailRow('Phone', customer.phone),
              _buildDetailRow('Status', (customer.isActive ?? true) ? 'Active' : 'Inactive'),
              _buildDetailRow('Role', 'Customer'),
              _buildDetailRow(
                'Account Created',
                '${customer.createdAt.day}/${customer.createdAt.month}/${customer.createdAt.year} at ${customer.createdAt.hour}:${customer.createdAt.minute}',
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

  Future<void> _deleteCustomer(Customer customer) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Customer'),
        content: Text(
          'Are you sure you want to delete ${customer.firstName} ${customer.lastName}?',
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
      await _db.deleteCustomer(customer.id!);
      if (!mounted) return;
      _refreshCustomers();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Customer deleted successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error deleting customer: $e')),
      );
    }
  }

    void _showCreateCustomerDialog() {
      final firstNameController = TextEditingController();
      final lastNameController = TextEditingController();
      final emailController = TextEditingController();
      final phoneController = TextEditingController();
      final passwordController = TextEditingController();

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Add New Customer'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: firstNameController,
                  decoration: const InputDecoration(
                    labelText: 'First Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: lastNameController,
                  decoration: const InputDecoration(
                    labelText: 'Last Name',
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
                if (firstNameController.text.isEmpty ||
                    lastNameController.text.isEmpty ||
                    emailController.text.isEmpty ||
                    phoneController.text.isEmpty ||
                    passwordController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please fill all fields')),
                  );
                  return;
                }

                try {
                  final customer = Customer(
                    firstName: firstNameController.text,
                    lastName: lastNameController.text,
                    email: emailController.text,
                    phone: phoneController.text,
                    password: passwordController.text,
                  );
                  await _db.insertCustomer(customer);
                  if (!mounted || !context.mounted) return;
                  Navigator.pop(context);
                  _refreshCustomers();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Customer added successfully'),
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
                backgroundColor: Colors.green,
              ),
              child: const Text('Add Customer'),
            ),
          ],
        ),
      );
    }

}
