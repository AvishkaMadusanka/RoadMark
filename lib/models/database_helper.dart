import 'dart:io';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';
import 'customer.dart';
import 'shop_owner.dart';
import 'admin.dart';

class DatabaseHelper {
  static const String _databaseName = 'uson_app.db';
  static const int _databaseVersion = 6;

  static const String customerTable = 'customers';
  static const String shopOwnerTable = 'shop_owners';
  static const String adminTable = 'admins';
  static const String bookingTable = 'bookings';
  static const String bookingMessageTable = 'booking_messages';

  // Column names
  static const String columnId = 'id';
  static const String columnFirstName = 'firstName';
  static const String columnLastName = 'lastName';
  static const String columnPhone = 'phone';
  static const String columnEmail = 'email';
  static const String columnPassword = 'password';
  static const String columnCreatedAt = 'createdAt';
  static const String columnProfileImagePath = 'profileImagePath';
  static const String columnLatitude = 'latitude';
  static const String columnLongitude = 'longitude';
  static const String columnBookingLatitude = 'bookingLatitude';
  static const String columnBookingLongitude = 'bookingLongitude';

  static const String columnShopName = 'shopName';
  static const String columnVehicleCategory = 'vehicleCategory';
  static const String columnLogoPath = 'logoPath';

  // Admin specific columns
  static const String columnRole = 'role';
  static const String columnIsActive = 'isActive';
  static const String columnLastLogin = 'lastLogin';
  static const String columnCustomerId = 'customerId';
  static const String columnShopId = 'shopId';
  static const String columnStatus = 'status';
  static const String columnBookingId = 'bookingId';
  static const String columnSender = 'sender';
  static const String columnMessage = 'message';

  static final DatabaseHelper _instance = DatabaseHelper._internal();

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    // Initialize FFI database factory for desktop platforms
    if (Platform.isWindows || Platform.isLinux) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    final String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Create customers table
    await db.execute('''
      CREATE TABLE $customerTable (
        $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnFirstName TEXT NOT NULL,
        $columnLastName TEXT NOT NULL,
        $columnPhone TEXT NOT NULL,
        $columnEmail TEXT NOT NULL UNIQUE,
        $columnPassword TEXT NOT NULL,
        $columnCreatedAt TEXT NOT NULL,
        $columnProfileImagePath TEXT,
        $columnLatitude REAL,
        $columnLongitude REAL,
        isActive INTEGER NOT NULL DEFAULT 1
      )
    ''');

    // Create shop_owners table
    await db.execute('''
      CREATE TABLE $shopOwnerTable (
        $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnShopName TEXT NOT NULL,
        $columnVehicleCategory TEXT NOT NULL,
        $columnPhone TEXT NOT NULL,
        $columnEmail TEXT NOT NULL UNIQUE,
        $columnPassword TEXT NOT NULL,
        $columnLogoPath TEXT,
        $columnProfileImagePath TEXT,
        latitude REAL,
        longitude REAL,
        $columnCreatedAt TEXT NOT NULL,
        isActive INTEGER NOT NULL DEFAULT 1,
        isFavorite INTEGER NOT NULL DEFAULT 0
      )
    ''');

    // Create admins table
    await db.execute('''
      CREATE TABLE $adminTable (
        $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnFirstName TEXT NOT NULL,
        $columnLastName TEXT NOT NULL,
        $columnEmail TEXT NOT NULL UNIQUE,
        $columnPassword TEXT NOT NULL,
        $columnRole TEXT NOT NULL DEFAULT 'admin',
        $columnIsActive INTEGER NOT NULL DEFAULT 1,
        $columnCreatedAt TEXT NOT NULL,
        $columnLastLogin TEXT
      )
    ''');

    // Create bookings table
    await db.execute('''
      CREATE TABLE $bookingTable (
        $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnCustomerId INTEGER NOT NULL,
        $columnShopId INTEGER NOT NULL,
        $columnStatus TEXT NOT NULL,
        $columnCreatedAt TEXT NOT NULL,
        $columnBookingLatitude REAL,
        $columnBookingLongitude REAL
      )
    ''');

    // Create booking messages table
    await db.execute('''
      CREATE TABLE $bookingMessageTable (
        $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnBookingId INTEGER NOT NULL,
        $columnSender TEXT NOT NULL,
        $columnMessage TEXT NOT NULL,
        $columnCreatedAt TEXT NOT NULL
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute(
        'ALTER TABLE $shopOwnerTable ADD COLUMN isFavorite INTEGER NOT NULL DEFAULT 0',
      );
    }
    if (oldVersion < 3) {
      await db.execute('''
        CREATE TABLE $bookingTable (
          $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
          $columnCustomerId INTEGER NOT NULL,
          $columnShopId INTEGER NOT NULL,
          $columnStatus TEXT NOT NULL,
          $columnCreatedAt TEXT NOT NULL
        )
      ''');
      await db.execute('''
        CREATE TABLE $bookingMessageTable (
          $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
          $columnBookingId INTEGER NOT NULL,
          $columnSender TEXT NOT NULL,
          $columnMessage TEXT NOT NULL,
          $columnCreatedAt TEXT NOT NULL
        )
      ''');
    }
    if (oldVersion < 4) {
      await db.execute(
        'ALTER TABLE $customerTable ADD COLUMN $columnProfileImagePath TEXT',
      );
      await db.execute(
        'ALTER TABLE $shopOwnerTable ADD COLUMN $columnProfileImagePath TEXT',
      );
    }
    if (oldVersion < 5) {
      await db.execute(
        'ALTER TABLE $customerTable ADD COLUMN $columnLatitude REAL',
      );
      await db.execute(
        'ALTER TABLE $customerTable ADD COLUMN $columnLongitude REAL',
      );
    }
    if (oldVersion < 6) {
      await db.execute(
        'ALTER TABLE $bookingTable ADD COLUMN $columnBookingLatitude REAL',
      );
      await db.execute(
        'ALTER TABLE $bookingTable ADD COLUMN $columnBookingLongitude REAL',
      );
    }
  }

  // Customer operations
  Future<int> insertCustomer(Customer customer) async {
    final db = await database;
    try {
      return await db.insert(
        customerTable,
        customer.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw Exception('Failed to insert customer: $e');
    }
  }

  Future<Customer?> getCustomerByEmail(String email) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      customerTable,
      where: '$columnEmail = ?',
      whereArgs: [email],
    );

    if (maps.isNotEmpty) {
      return Customer.fromMap(maps.first);
    }
    return null;
  }

  Future<Customer?> getCustomerByPhone(String phone) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      customerTable,
      where: '$columnPhone = ?',
      whereArgs: [phone],
    );

    if (maps.isNotEmpty) {
      return Customer.fromMap(maps.first);
    }
    return null;
  }

  Future<List<Customer>> getAllCustomers() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(customerTable);
    return List.generate(maps.length, (i) => Customer.fromMap(maps[i]));
  }

  Future<int> updateCustomer(Customer customer) async {
    final db = await database;
    return await db.update(
      customerTable,
      customer.toMap(),
      where: '$columnId = ?',
      whereArgs: [customer.id],
    );
  }

  Future<int> deleteCustomer(int id) async {
    final db = await database;
    return await db.delete(
      customerTable,
      where: '$columnId = ?',
      whereArgs: [id],
    );
  }

  // Shop Owner operations
  Future<int> insertShopOwner(ShopOwner shopOwner) async {
    final db = await database;
    try {
      return await db.insert(
        shopOwnerTable,
        shopOwner.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw Exception('Failed to insert shop owner: $e');
    }
  }

  Future<ShopOwner?> getShopOwnerByEmail(String email) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      shopOwnerTable,
      where: '$columnEmail = ?',
      whereArgs: [email],
    );

    if (maps.isNotEmpty) {
      return ShopOwner.fromMap(maps.first);
    }
    return null;
  }

  Future<ShopOwner?> getShopOwnerByPhone(String phone) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      shopOwnerTable,
      where: '$columnPhone = ?',
      whereArgs: [phone],
    );

    if (maps.isNotEmpty) {
      return ShopOwner.fromMap(maps.first);
    }
    return null;
  }

  Future<List<ShopOwner>> getAllShopOwners() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(shopOwnerTable);
    return List.generate(maps.length, (i) => ShopOwner.fromMap(maps[i]));
  }

  Future<int> updateShopOwner(ShopOwner shopOwner) async {
    final db = await database;
    return await db.update(
      shopOwnerTable,
      shopOwner.toMap(),
      where: '$columnId = ?',
      whereArgs: [shopOwner.id],
    );
  }

  Future<int> deleteShopOwner(int id) async {
    final db = await database;
    return await db.delete(
      shopOwnerTable,
      where: '$columnId = ?',
      whereArgs: [id],
    );
  }

  // Admin operations
  Future<int> insertAdmin(Admin admin) async {
    final db = await database;
    try {
      return await db.insert(
        adminTable,
        admin.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw Exception('Failed to insert admin: $e');
    }
  }

  Future<Admin?> getAdminByEmail(String email) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      adminTable,
      where: '$columnEmail = ?',
      whereArgs: [email],
    );

    if (maps.isNotEmpty) {
      return Admin.fromMap(maps.first);
    }
    return null;
  }

  Future<Admin?> getAdminById(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      adminTable,
      where: '$columnId = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return Admin.fromMap(maps.first);
    }
    return null;
  }

  Future<List<Admin>> getAllAdmins() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(adminTable);
    return List.generate(maps.length, (i) => Admin.fromMap(maps[i]));
  }

  Future<List<Admin>> getActiveAdmins() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      adminTable,
      where: '$columnIsActive = ?',
      whereArgs: [1],
    );
    return List.generate(maps.length, (i) => Admin.fromMap(maps[i]));
  }

  Future<int> updateAdmin(Admin admin) async {
    final db = await database;
    return await db.update(
      adminTable,
      admin.toMap(),
      where: '$columnId = ?',
      whereArgs: [admin.id],
    );
  }

  Future<int> updateAdminLastLogin(int adminId) async {
    final db = await database;
    return await db.update(
      adminTable,
      {columnLastLogin: DateTime.now().toIso8601String()},
      where: '$columnId = ?',
      whereArgs: [adminId],
    );
  }

  Future<int> deactivateAdmin(int adminId) async {
    final db = await database;
    return await db.update(
      adminTable,
      {columnIsActive: 0},
      where: '$columnId = ?',
      whereArgs: [adminId],
    );
  }

  Future<int> activateAdmin(int adminId) async {
    final db = await database;
    return await db.update(
      adminTable,
      {columnIsActive: 1},
      where: '$columnId = ?',
      whereArgs: [adminId],
    );
  }

  Future<int> deleteAdmin(int id) async {
    final db = await database;
    return await db.delete(
      adminTable,
      where: '$columnId = ?',
      whereArgs: [id],
    );
  }

  // Booking operations
  Future<int> createBooking({
    required int customerId,
    required int shopId,
    double? customerLatitude,
    double? customerLongitude,
    String status = 'booked',
  }) async {
    final db = await database;
    return await db.insert(
      bookingTable,
      {
        columnCustomerId: customerId,
        columnShopId: shopId,
        columnStatus: status,
        columnCreatedAt: DateTime.now().toIso8601String(),
        columnBookingLatitude: customerLatitude,
        columnBookingLongitude: customerLongitude,
      },
    );
  }

  Future<Map<String, dynamic>?> getLatestBookingForCustomerShop({
    required int customerId,
    required int shopId,
  }) async {
    final db = await database;
    final results = await db.query(
      bookingTable,
      where: '$columnCustomerId = ? AND $columnShopId = ?',
      whereArgs: [customerId, shopId],
      orderBy: '$columnCreatedAt DESC',
      limit: 1,
    );
    if (results.isNotEmpty) {
      return Map<String, dynamic>.from(results.first);
    }
    return null;
  }

  Future<int?> getBookingIdForCustomerShop({required int customerId, required int shopId}) async {
    final db = await database;
    final results = await db.query(
      bookingTable,
      where: '$columnCustomerId = ? AND $columnShopId = ? AND $columnStatus = ?',
      whereArgs: [customerId, shopId, 'booked'],
      orderBy: '$columnCreatedAt DESC',
      limit: 1,
    );
    if (results.isNotEmpty) {
      return results.first[columnId] as int?;
    }
    return null;
  }

  Future<int> insertBookingMessage({
    required int bookingId,
    required String sender,
    required String message,
  }) async {
    final db = await database;
    return await db.insert(
      bookingMessageTable,
      {
        columnBookingId: bookingId,
        columnSender: sender,
        columnMessage: message,
        columnCreatedAt: DateTime.now().toIso8601String(),
      },
    );
  }

  Future<List<Map<String, dynamic>>> getBookingsForShopOwner(int shopId) async {
    final db = await database;
    return await db.rawQuery('''
      SELECT b.$columnId as bookingId,
              b.$columnCustomerId as customerId,
             b.$columnCreatedAt as createdAt,
             b.$columnStatus as status,
              b.$columnBookingLatitude as bookingLatitude,
              b.$columnBookingLongitude as bookingLongitude,
             c.$columnFirstName as customerFirstName,
             c.$columnLastName as customerLastName,
             c.$columnPhone as customerPhone,
             c.$columnEmail as customerEmail,
             c.$columnLatitude as customerLatitude,
             c.$columnLongitude as customerLongitude,
             bm.$columnMessage as lastMessage,
             bm.$columnSender as lastMessageSender,
             bm.$columnCreatedAt as lastMessageAt
      FROM $bookingTable b
      INNER JOIN $customerTable c ON c.$columnId = b.$columnCustomerId
      LEFT JOIN $bookingMessageTable bm
        ON bm.$columnBookingId = b.$columnId
       AND bm.$columnCreatedAt = (
          SELECT MAX($columnCreatedAt)
          FROM $bookingMessageTable
          WHERE $columnBookingId = b.$columnId
        )
      WHERE b.$columnShopId = ?
      ORDER BY b.$columnCreatedAt DESC
    ''', [shopId]);
  }

  Future<int> updateBookingStatus({required int bookingId, required String status}) async {
    final db = await database;
    return await db.update(
      bookingTable,
      {columnStatus: status},
      where: '$columnId = ?',
      whereArgs: [bookingId],
    );
  }

  // Get shops by vehicle category
  Future<List<ShopOwner>> getShopOwnersByVehicleCategory(String vehicleCategory) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      shopOwnerTable,
      where: 'vehicleCategory = ?',
      whereArgs: [vehicleCategory],
    );
    return List.generate(maps.length, (i) => ShopOwner.fromMap(maps[i]));
  }

  // Get shops by multiple vehicle categories
  Future<List<ShopOwner>> getShopOwnersByVehicleCategories(List<String> categories) async {
    if (categories.isEmpty) return [];
    final db = await database;
    final placeholders = List.filled(categories.length, '?').join(',');
    final List<Map<String, dynamic>> maps = await db.query(
      shopOwnerTable,
      where: 'vehicleCategory IN ($placeholders)',
      whereArgs: categories,
    );
    return List.generate(maps.length, (i) => ShopOwner.fromMap(maps[i]));
  }

  // Helper: Get customer vehicle categories (stub, replace with real logic)
  Future<List<String>> getCustomerVehicleCategories(String email) async {
    final db = await database;
    final results = await db.rawQuery('''
      SELECT DISTINCT s.$columnVehicleCategory as vehicleCategory
      FROM $customerTable c
      INNER JOIN $bookingTable b ON b.$columnCustomerId = c.$columnId
      INNER JOIN $shopOwnerTable s ON s.$columnId = b.$columnShopId
      WHERE c.$columnEmail = ?
    ''', [email]);

    final categories = <String>{};
    for (final row in results) {
      final raw = (row['vehicleCategory'] as String?) ?? '';
      if (raw.isEmpty) continue;
      for (final item in raw.split(',')) {
        final normalized = item.trim();
        if (normalized.isNotEmpty) {
          categories.add(normalized);
        }
      }
    }
    return categories.toList();
  }

  // Close database
  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
    }
  }
}
