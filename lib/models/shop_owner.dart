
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
      shopName: map['shopName'],
      vehicleCategory: map['vehicleCategory'],
      phone: map['phone'],
      email: map['email'],
      password: map['password'],
      logoPath: map['logoPath'],
      profileImagePath: map['profileImagePath'],
      latitude: map['latitude'],
      longitude: map['longitude'],
      createdAt: DateTime.parse(map['createdAt']),
      isActive: map['isActive'] ?? 1,
      isFavorite: map['isFavorite'] == 1,
    );
  }

  @override
  String toString() {
    return 'ShopOwner{id: $id, shopName: $shopName, email: $email, latitude: $latitude, longitude: $longitude, isActive: $isActive, isFavorite: $isFavorite}';
  }
}
