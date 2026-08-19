class Admin {
  int? id;
  String firstName;
  String lastName;
  String email;
  String password;
  String role;
  bool isActive;
  DateTime createdAt;
  DateTime? lastLogin;

  Admin({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    this.role = 'admin',
    this.isActive = true,
    DateTime? createdAt,
    this.lastLogin,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'password': password,
      'role': role,
      'isActive': isActive ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
      'lastLogin': lastLogin?.toIso8601String(),
    };
  }

  factory Admin.fromMap(Map<String, dynamic> map) {
    return Admin(
      id: map['id'],
      firstName: (map['firstName'] ?? '').toString(),
      lastName: (map['lastName'] ?? '').toString(),
      email: (map['email'] ?? '').toString(),
      password: (map['password'] ?? '').toString(),
      role: (map['role'] ?? 'admin').toString(),
      isActive: map['isActive'] == 1 || map['isActive'] == true,
      createdAt: map['createdAt'] != null
          ? DateTime.tryParse(map['createdAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
      lastLogin: map['lastLogin'] != null
          ? DateTime.tryParse(map['lastLogin'].toString())
          : null,
    );
  }

  @override
  String toString() {
    return 'Admin{id: , firstName: , lastName: , email: , role: , isActive: }';
  }
}
