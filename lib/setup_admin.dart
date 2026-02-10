import 'dart:developer' as developer;
import 'package:flutter/material.dart';
import 'models/database_helper.dart';
import 'models/admin.dart' as admin_model;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final db = DatabaseHelper();
  
  try {
    // Create the super admin
    final superAdmin = admin_model.Admin(
      firstName: 'RoadMarkAdmin',
      lastName: 'System',
      email: 'admin@roadmark.com',
      password: 'RoadMark@0618\$admin',
      role: 'super_admin',
      isActive: true,
    );
    
    final adminId = await db.insertAdmin(superAdmin);
    
    developer.log('✓ Super Admin created successfully!');
    developer.log('  ID: $adminId');
    developer.log('  Name: ${superAdmin.firstName} ${superAdmin.lastName}');
    developer.log('  Email: ${superAdmin.email}');
    developer.log('  Password: ${superAdmin.password}');
    developer.log('  Role: ${superAdmin.role}');
    developer.log('  Status: Active');
    developer.log('\nAdmin setup complete!');
    
  } catch (e) {
    developer.log('✗ Error creating admin: $e');
  }
}
