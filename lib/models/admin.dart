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
      firstName: map['firstName'],
      lastName: map['lastName'],
      email: map['email'],
      password: map['password'],
      role: map['role'] ?? 'admin',
      isActive: map['isActive'] == 1,
      createdAt: DateTime.parse(map['createdAt']),
      lastLogin: map['lastLogin'] != null ? DateTime.parse(map['lastLogin']) : null,
    );
  }

  @override
  String toString() {
    return 'Admin{id: , firstName: , lastName: , email: , role: , isActive: }';
  }
}
