
class ShopOwner {
  int? id;
  String shopName;
  String vehicleCategory;
  String phone;
  String email;
  String password;
  String? logoPath;
  String? profileImagePath;
  double? latitude;
  double? longitude;
  DateTime createdAt;
  int isActive;
  bool isFavorite;

  ShopOwner({
    this.id,
    required this.shopName,
    required this.vehicleCategory,
    required this.phone,
    required this.email,
    required this.password,
    this.logoPath,
    this.profileImagePath,
    this.latitude,
    this.longitude,
    DateTime? createdAt,
    this.isActive = 1,
    this.isFavorite = false,
  }) : createdAt = createdAt ?? DateTime.now();

  // Convert ShopOwner to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'shopName': shopName,
      'vehicleCategory': vehicleCategory,
      'phone': phone,
      'email': email,
      'password': password,
      'logoPath': logoPath,
      'profileImagePath': profileImagePath,
      'latitude': latitude,
      'longitude': longitude,
      'createdAt': createdAt.toIso8601String(),
      'isActive': isActive,
      'isFavorite': isFavorite ? 1 : 0,
    };
  }

  // Create ShopOwner from Map
  factory ShopOwner.fromMap(Map<String, dynamic> map) {
    return ShopOwner(
      id: map['id'],
      shopName: (map['shopName'] ?? '').toString(),
      vehicleCategory: (map['vehicleCategory'] ?? '').toString(),
      phone: (map['phone'] ?? '').toString(),
      email: (map['email'] ?? '').toString(),
      password: (map['password'] ?? '').toString(),
      logoPath: map['logoPath']?.toString(),
      profileImagePath: map['profileImagePath']?.toString(),
      latitude: map['latitude'] is num ? (map['latitude'] as num).toDouble() : null,
      longitude: map['longitude'] is num ? (map['longitude'] as num).toDouble() : null,
      createdAt: map['createdAt'] != null
          ? DateTime.tryParse(map['createdAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
      isActive: map['isActive'] ?? 1,
      isFavorite: map['isFavorite'] == 1 || map['isFavorite'] == true,
    );
  }

  @override
  String toString() {
    return 'ShopOwner{id: $id, shopName: $shopName, email: $email, latitude: $latitude, longitude: $longitude, isActive: $isActive, isFavorite: $isFavorite}';
  }
}
