class Customer {
  int? id;
  String firstName;
  String lastName;
  String phone;
  String email;
  String password;
  String? profileImagePath;
  double? latitude;
  double? longitude;
  DateTime createdAt;
  bool? isActive;

  Customer({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.email,
    required this.password,
    this.profileImagePath,
    this.latitude,
    this.longitude,
    DateTime? createdAt,
    this.isActive = true,
  }) : createdAt = createdAt ?? DateTime.now();

  // Convert Customer to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'phone': phone,
      'email': email,
      'password': password,
      'profileImagePath': profileImagePath,
      'latitude': latitude,
      'longitude': longitude,
      'createdAt': createdAt.toIso8601String(),
      'isActive': (isActive ?? true) ? 1 : 0,
    };
  }

  // Create Customer from Map
  factory Customer.fromMap(Map<String, dynamic> map) {
    return Customer(
      id: map['id'],
      firstName: (map['firstName'] ?? '').toString(),
      lastName: (map['lastName'] ?? '').toString(),
      phone: (map['phone'] ?? '').toString(),
      email: (map['email'] ?? '').toString(),
      password: (map['password'] ?? '').toString(),
      profileImagePath: map['profileImagePath']?.toString(),
      latitude: map['latitude'] is num ? (map['latitude'] as num).toDouble() : null,
      longitude: map['longitude'] is num ? (map['longitude'] as num).toDouble() : null,
      createdAt: map['createdAt'] != null
          ? DateTime.tryParse(map['createdAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
      isActive: map['isActive'] == null ? true : map['isActive'] == 1 || map['isActive'] == true,
    );
  }

  @override
  String toString() {
    return 'Customer{id: $id, firstName: $firstName, lastName: $lastName, email: $email}';
  }
}
