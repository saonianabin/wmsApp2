class InventoryItem {
  final String id;
  final String sku;
  final String name;
  final String category;
  final int quantity;
  final String unit;
  final String location;
  final double minStock;
  final double maxStock;
  final DateTime lastUpdated;

  InventoryItem({
    required this.id,
    required this.sku,
    required this.name,
    required this.category,
    required this.quantity,
    required this.unit,
    required this.location,
    required this.minStock,
    required this.maxStock,
    required this.lastUpdated,
  });

  bool get isLowStock => quantity <= minStock;
  bool get isOverStock => quantity >= maxStock;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sku': sku,
      'name': name,
      'category': category,
      'quantity': quantity,
      'unit': unit,
      'location': location,
      'minStock': minStock,
      'maxStock': maxStock,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  factory InventoryItem.fromJson(Map<String, dynamic> json) {
    return InventoryItem(
      id: json['id'],
      sku: json['sku'],
      name: json['name'],
      category: json['category'],
      quantity: json['quantity'],
      unit: json['unit'],
      location: json['location'],
      minStock: json['minStock'],
      maxStock: json['maxStock'],
      lastUpdated: DateTime.parse(json['lastUpdated']),
    );
  }
}
