enum MovementType {
  inbound,
  outbound,
  adjustment,
}

enum MovementStatus {
  pending,
  processing,
  completed,
  cancelled,
}

class Movement {
  final String id;
  final MovementType type;
  final MovementStatus status;
  final String itemId;
  final String itemName;
  final String sku;
  final int quantity;
  final String unit;
  final String? sourceLocation;
  final String? targetLocation;
  final DateTime createdAt;
  final DateTime? completedAt;
  final String? documentNumber;
  final String? remarks;

  Movement({
    required this.id,
    required this.type,
    required this.status,
    required this.itemId,
    required this.itemName,
    required this.sku,
    required this.quantity,
    required this.unit,
    this.sourceLocation,
    this.targetLocation,
    required this.createdAt,
    this.completedAt,
    this.documentNumber,
    this.remarks,
  });

  String get typeLabel {
    switch (type) {
      case MovementType.inbound:
        return '入库';
      case MovementType.outbound:
        return '出库';
      case MovementType.adjustment:
        return '调整';
    }
  }

  String get statusLabel {
    switch (status) {
      case MovementStatus.pending:
        return '待处理';
      case MovementStatus.processing:
        return '处理中';
      case MovementStatus.completed:
        return '已完成';
      case MovementStatus.cancelled:
        return '已取消';
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'status': status.name,
      'itemId': itemId,
      'itemName': itemName,
      'sku': sku,
      'quantity': quantity,
      'unit': unit,
      'sourceLocation': sourceLocation,
      'targetLocation': targetLocation,
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'documentNumber': documentNumber,
      'remarks': remarks,
    };
  }

  factory Movement.fromJson(Map<String, dynamic> json) {
    return Movement(
      id: json['id'],
      type: MovementType.values.firstWhere((e) => e.name == json['type']),
      status: MovementStatus.values.firstWhere((e) => e.name == json['status']),
      itemId: json['itemId'],
      itemName: json['itemName'],
      sku: json['sku'],
      quantity: json['quantity'],
      unit: json['unit'],
      sourceLocation: json['sourceLocation'],
      targetLocation: json['targetLocation'],
      createdAt: DateTime.parse(json['createdAt']),
      completedAt: json['completedAt'] != null 
          ? DateTime.parse(json['completedAt']) 
          : null,
      documentNumber: json['documentNumber'],
      remarks: json['remarks'],
    );
  }
}
