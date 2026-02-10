import 'dart:developer' as developer;
import 'dart:io';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';

void main() async {
  // Initialize FFI for Windows
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  // Get database path
  final databasesPath = await getDatabasesPath();
  final path = join(databasesPath, 'uson_app.db');

  developer.log('Database path: $path');
  
  // Open database
  final db = await openDatabase(path, version: 1);

  try {
    // Create admins table if it doesn't exist
    await db.execute('''
      CREATE TABLE IF NOT EXISTS admins (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        firstName TEXT NOT NULL,
        lastName TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        role TEXT NOT NULL DEFAULT 'admin',
        isActive INTEGER NOT NULL DEFAULT 1,
        createdAt TEXT NOT NULL,
        lastLogin TEXT
      )
    ''');

    developer.log('Admin table created/verified');

    // Insert super admin
    final adminId = await db.insert(
      'admins',
      {
        'firstName': 'RoadMarkAdmin',
        'lastName': 'System',
        'email': 'admin@roadmark.com',
        'password': 'RoadMark@0618\$admin',
        'role': 'super_admin',
        'isActive': 1,
        'createdAt': DateTime.now().toIso8601String(),
      },
    );

    developer.log('\n✓ Super Admin created successfully!');
    developer.log('  ID: $adminId');
    developer.log('  Name: RoadMarkAdmin System');
    developer.log('  Email: admin@roadmark.com');
    developer.log('  Password: RoadMark@0618\$admin');
    developer.log('  Role: super_admin');
    developer.log('  Status: Active\n');
    
    // Verify by querying
    final admins = await db.query('admins');
    developer.log('Total admins in database: ${admins.length}');
    
  } catch (e) {
    developer.log('✗ Error: $e');
  } finally {
    await db.close();
  }

  exit(0);
}
