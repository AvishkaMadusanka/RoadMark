import 'package:firebase_database/firebase_database.dart';

import 'admin.dart';
import 'customer.dart';
import 'shop_owner.dart';

class DatabaseHelper {
  static const String customerTable = 'customers';
  static const String shopOwnerTable = 'shop_owners';
  static const String adminTable = 'admins';
  static const String bookingTable = 'bookings';
  static const String bookingMessageTable = 'booking_messages';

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

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  final DatabaseReference _root = FirebaseDatabase.instance.ref();

  DatabaseReference get customersRef => _root.child(customerTable);
  DatabaseReference get shopOwnersRef => _root.child(shopOwnerTable);
  DatabaseReference get adminsRef => _root.child(adminTable);
  DatabaseReference get bookingsRef => _root.child(bookingTable);
  DatabaseReference get bookingMessagesRef => _root.child(bookingMessageTable);

  static int _generateId() => DateTime.now().millisecondsSinceEpoch;

  Map<String, dynamic>? _readSingleMap(DataSnapshot snapshot) {
    final value = snapshot.value;
    if (value is! Map) {
      return null;
    }

    Map<String, dynamic> map = <String, dynamic>{};
    if (value.length == 1 && value.values.first is Map) {
      final entry = value.entries.first;
      final itemValue = entry.value;
      if (itemValue is Map) {
        for (final child in itemValue.entries) {
          map[child.key.toString()] = child.value;
        }
      }
      if (map['id'] == null) {
        map['id'] = int.tryParse(entry.key.toString()) ?? 0;
      }
      return map;
    }

    for (final entry in value.entries) {
      map[entry.key.toString()] = entry.value;
    }

    if (map['id'] == null) {
      map['id'] = int.tryParse(snapshot.key ?? '0') ?? 0;
    }
    return map;
  }

  List<Map<String, dynamic>> _readListMap(DataSnapshot snapshot) {
    final value = snapshot.value;
    if (value is! Map) {
      return const <Map<String, dynamic>>[];
    }

    final list = <Map<String, dynamic>>[];
    for (final entry in (value).entries) {
      final map = <String, dynamic>{};
      final itemValue = entry.value;
      if (itemValue is Map) {
        for (final child in (itemValue).entries) {
          map[child.key.toString()] = child.value;
        }
      }
      if (map['id'] == null) {
        map['id'] = int.tryParse(entry.key.toString()) ?? 0;
      }
      list.add(map);
    }
    return list;
  }

  Future<T?> _readOne<T>(Query query, T Function(Map<String, dynamic>) parser) async {
    final snapshot = await query.get();
    final data = _readSingleMap(snapshot);
    if (data == null) return null;
    return parser(data);
  }

  Future<List<T>> _readAll<T>(DatabaseReference ref, T Function(Map<String, dynamic>) parser) async {
    final snapshot = await ref.get();
    final data = _readListMap(snapshot);
    return data.map((item) => parser(item)).toList();
  }

  Future<int> insertCustomer(Customer customer) async {
    final id = customer.id ?? _generateId();
    final map = customer.toMap();
    map['id'] = id;
    await customersRef.child(id.toString()).set(map);
    return id;
  }

  Future<Customer?> getCustomerByEmail(String email) async {
    return _readOne(customersRef.orderByChild(columnEmail).equalTo(email), Customer.fromMap);
  }

  Future<Customer?> getCustomerByPhone(String phone) async {
    return _readOne(customersRef.orderByChild(columnPhone).equalTo(phone), Customer.fromMap);
  }

  Future<Customer?> getCustomerById(int id) async {
    final snapshot = await customersRef.child(id.toString()).get();
    final data = _readSingleMap(snapshot);
    if (data == null) return null;
    return Customer.fromMap(data);
  }

  Future<List<Customer>> getAllCustomers() async {
    return _readAll(customersRef, Customer.fromMap);
  }

  Future<int> updateCustomer(Customer customer) async {
    final id = customer.id ?? _generateId();
    final map = customer.toMap();
    map['id'] = id;
    await customersRef.child(id.toString()).set(map);
    return 1;
  }

  Future<int> deleteCustomer(int id) async {
    await customersRef.child(id.toString()).remove();
    return 1;
  }

  Future<int> insertShopOwner(ShopOwner shopOwner) async {
    final id = shopOwner.id ?? _generateId();
    final map = shopOwner.toMap();
    map['id'] = id;
    await shopOwnersRef.child(id.toString()).set(map);
    return id;
  }

  Future<ShopOwner?> getShopOwnerByEmail(String email) async {
    return _readOne(shopOwnersRef.orderByChild(columnEmail).equalTo(email), ShopOwner.fromMap);
  }

  Future<ShopOwner?> getShopOwnerByPhone(String phone) async {
    return _readOne(shopOwnersRef.orderByChild(columnPhone).equalTo(phone), ShopOwner.fromMap);
  }

  Future<ShopOwner?> getShopOwnerById(int id) async {
    final snapshot = await shopOwnersRef.child(id.toString()).get();
    final data = _readSingleMap(snapshot);
    if (data == null) return null;
    return ShopOwner.fromMap(data);
  }

  Future<List<ShopOwner>> getAllShopOwners() async {
    return _readAll(shopOwnersRef, ShopOwner.fromMap);
  }

  Future<int> updateShopOwner(ShopOwner shopOwner) async {
    final id = shopOwner.id ?? _generateId();
    final map = shopOwner.toMap();
    map['id'] = id;
    await shopOwnersRef.child(id.toString()).set(map);
    return 1;
  }

  Future<int> deleteShopOwner(int id) async {
    await shopOwnersRef.child(id.toString()).remove();
    return 1;
  }

  Future<int> insertAdmin(Admin admin) async {
    final id = admin.id ?? _generateId();
    final map = admin.toMap();
    map['id'] = id;
    await adminsRef.child(id.toString()).set(map);
    return id;
  }

  Future<Admin?> getAdminByEmail(String email) async {
    return _readOne(adminsRef.orderByChild(columnEmail).equalTo(email), Admin.fromMap);
  }

  Future<Admin?> getAdminById(int id) async {
    final snapshot = await adminsRef.child(id.toString()).get();
    final data = _readSingleMap(snapshot);
    if (data == null) return null;
    return Admin.fromMap(data);
  }

  Future<List<Admin>> getAllAdmins() async {
    return _readAll(adminsRef, Admin.fromMap);
  }

  Future<List<Admin>> getActiveAdmins() async {
    final admins = await getAllAdmins();
    return admins.where((admin) => admin.isActive).toList();
  }

  Future<int> updateAdmin(Admin admin) async {
    final id = admin.id ?? _generateId();
    final map = admin.toMap();
    map['id'] = id;
    await adminsRef.child(id.toString()).set(map);
    return 1;
  }

  Future<int> updateAdminLastLogin(int adminId) async {
    await adminsRef.child(adminId.toString()).update({
      columnLastLogin: DateTime.now().toIso8601String(),
    });
    return 1;
  }

  Future<int> deactivateAdmin(int adminId) async {
    await adminsRef.child(adminId.toString()).update({columnIsActive: 0});
    return 1;
  }

  Future<int> activateAdmin(int adminId) async {
    await adminsRef.child(adminId.toString()).update({columnIsActive: 1});
    return 1;
  }

  Future<int> deleteAdmin(int id) async {
    await adminsRef.child(id.toString()).remove();
    return 1;
  }

  Future<int> createBooking({
    required int customerId,
    required int shopId,
    double? customerLatitude,
    double? customerLongitude,
    String status = 'booked',
  }) async {
    final id = _generateId();
    final data = {
      columnId: id,
      columnCustomerId: customerId,
      columnShopId: shopId,
      columnStatus: status,
      columnCreatedAt: DateTime.now().toIso8601String(),
      columnBookingLatitude: customerLatitude,
      columnBookingLongitude: customerLongitude,
    };
    await bookingsRef.child(id.toString()).set(data);
    return id;
  }

  Future<Map<String, dynamic>?> getLatestBookingForCustomerShop({
    required int customerId,
    required int shopId,
  }) async {
    final bookings = await _readAll(bookingsRef, (map) => map);
    final matches = bookings.where((booking) {
      final bookingCustomerId = int.tryParse(booking[columnCustomerId].toString()) ?? 0;
      final bookingShopId = int.tryParse(booking[columnShopId].toString()) ?? 0;
      return bookingCustomerId == customerId && bookingShopId == shopId;
    }).toList();

    matches.sort((a, b) {
      final aDate = (a[columnCreatedAt] ?? '').toString();
      final bDate = (b[columnCreatedAt] ?? '').toString();
      return bDate.compareTo(aDate);
    });

    return matches.isNotEmpty ? matches.first : null;
  }

  Future<int?> getBookingIdForCustomerShop({
    required int customerId,
    required int shopId,
  }) async {
    final bookings = await _readAll(bookingsRef, (map) => map);
    final matches = bookings.where((booking) {
      final bookingCustomerId = int.tryParse(booking[columnCustomerId].toString()) ?? 0;
      final bookingShopId = int.tryParse(booking[columnShopId].toString()) ?? 0;
      return bookingCustomerId == customerId &&
          bookingShopId == shopId &&
          booking[columnStatus] == 'booked';
    }).toList();

    if (matches.isEmpty) return null;
    matches.sort((a, b) {
      final aDate = (a[columnCreatedAt] ?? '').toString();
      final bDate = (b[columnCreatedAt] ?? '').toString();
      return bDate.compareTo(aDate);
    });
    return int.tryParse(matches.first[columnId].toString());
  }

  Future<int> insertBookingMessage({
    required int bookingId,
    required String sender,
    required String message,
  }) async {
    final id = _generateId();
    final data = {
      columnId: id,
      columnBookingId: bookingId,
      columnSender: sender,
      columnMessage: message,
      columnCreatedAt: DateTime.now().toIso8601String(),
    };
    await bookingMessagesRef.child(id.toString()).set(data);
    return id;
  }

  Future<List<Map<String, dynamic>>> getBookingsForShopOwner(int shopId) async {
    final bookings = await _readAll(bookingsRef, (map) => map);
    final filtered = bookings.where((booking) {
      final bookingShopId = int.tryParse(booking[columnShopId].toString()) ?? 0;
      return bookingShopId == shopId;
    }).toList();

    filtered.sort((a, b) {
      final aDate = (a[columnCreatedAt] ?? '').toString();
      final bDate = (b[columnCreatedAt] ?? '').toString();
      return bDate.compareTo(aDate);
    });

    final messages = await _readAll(bookingMessagesRef, (map) => map);
    final result = <Map<String, dynamic>>[];

    for (final booking in filtered) {
      final bookingId = int.tryParse(booking[columnId].toString()) ?? 0;
      final customerId = int.tryParse(booking[columnCustomerId].toString()) ?? 0;
      final customer = await getCustomerById(customerId);
      final latest = messages.where((message) {
        final msgBookingId = int.tryParse(message[columnBookingId].toString()) ?? 0;
        return msgBookingId == bookingId;
      }).toList();
      latest.sort((a, b) {
        final aDate = (a[columnCreatedAt] ?? '').toString();
        final bDate = (b[columnCreatedAt] ?? '').toString();
        return bDate.compareTo(aDate);
      });

      final item = Map<String, dynamic>.from(booking);
      item['customerFirstName'] = customer?.firstName ?? '';
      item['customerLastName'] = customer?.lastName ?? '';
      item['customerPhone'] = customer?.phone ?? '';
      item['customerEmail'] = customer?.email ?? '';
      item['customerLatitude'] = customer?.latitude;
      item['customerLongitude'] = customer?.longitude;
      item['lastMessage'] = latest.isNotEmpty ? latest.first[columnMessage] : null;
      item['lastMessageSender'] = latest.isNotEmpty ? latest.first[columnSender] : null;
      item['lastMessageAt'] = latest.isNotEmpty ? latest.first[columnCreatedAt] : null;
      result.add(item);
    }

    return result;
  }

  Future<int> updateBookingStatus({
    required int bookingId,
    required String status,
  }) async {
    await bookingsRef.child(bookingId.toString()).update({columnStatus: status});
    return 1;
  }

  Future<List<ShopOwner>> getShopOwnersByVehicleCategory(String vehicleCategory) async {
    final owners = await getAllShopOwners();
    return owners
        .where((owner) => owner.vehicleCategory.toLowerCase().contains(vehicleCategory.toLowerCase()))
        .toList();
  }

  Future<List<ShopOwner>> getShopOwnersByVehicleCategories(List<String> categories) async {
    if (categories.isEmpty) return const <ShopOwner>[];
    final owners = await getAllShopOwners();
    final normalized = categories.map((value) => value.toLowerCase()).toSet();
    return owners
        .where((owner) => normalized.any((category) => owner.vehicleCategory.toLowerCase().contains(category)))
        .toList();
  }

  Future<List<String>> getCustomerVehicleCategories(String email) async {
    final customer = await getCustomerByEmail(email);
    if (customer == null) return const <String>[];

    final bookings = await _readAll(bookingsRef, (map) => map);
    final categories = <String>{};
    for (final booking in bookings) {
      final bookingCustomerId = int.tryParse(booking[columnCustomerId].toString()) ?? 0;
      if (bookingCustomerId != (customer.id ?? 0)) continue;

      final shopId = int.tryParse(booking[columnShopId].toString()) ?? 0;
      final shop = await getShopOwnerById(shopId);
      if (shop == null) continue;

      for (final item in shop.vehicleCategory.split(',')) {
        final normalized = item.trim();
        if (normalized.isNotEmpty) categories.add(normalized);
      }
    }

    return categories.toList();
  }

  Future<void> close() async {}
}
