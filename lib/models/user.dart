class User {
  final String id;
  final String name;
  final String phone;
  final String role;
  final String warehouse;
  final DateTime createdAt;

  User({
    required this.id,
    required this.name,
    required this.phone,
    required this.role,
    required this.warehouse,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'role': role,
      'warehouse': warehouse,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      role: json['role'],
      warehouse: json['warehouse'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
