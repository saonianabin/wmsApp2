import 'inventory_item.dart';
import 'movement.dart';
import 'user.dart';
import 'dart:math';

final random = Random();

List<InventoryItem> getMockInventoryItems() {
  final categories = ['电子元件', '机械零件', '包装材料', '办公用品', '原材料'];
  final units = ['个', '箱', '包', '千克', '米'];
  final locations = [
    'A-01-01', 'A-01-02', 'A-02-01', 'B-01-01', 'B-01-02',
    'B-02-01', 'C-01-01', 'C-01-02', 'C-02-01', 'D-01-01'
  ];

  final items = [
    ('SKU001', '电阻器 10K', '电子元件'),
    ('SKU002', '电容器 100μF', '电子元件'),
    ('SKU003', '二极管 IN4007', '电子元件'),
    ('SKU004', 'M3螺丝', '机械零件'),
    ('SKU005', 'M4螺母', '机械零件'),
    ('SKU006', '弹簧垫圈', '机械零件'),
    ('SKU007', '纸箱 50x30x40', '包装材料'),
    ('SKU008', '泡沫填充物', '包装材料'),
    ('SKU009', '封箱胶带', '包装材料'),
    ('SKU010', 'A4打印纸', '办公用品'),
    ('SKU011', '圆珠笔', '办公用品'),
    ('SKU012', '文件夹', '办公用品'),
    ('SKU013', '钢板 3mm', '原材料'),
    ('SKU014', '铝合金型材', '原材料'),
    ('SKU015', '不锈钢管', '原材料'),
  ];

  return items.map((item) {
    final index = random.nextInt(categories.length);
    return InventoryItem(
      id: 'INV${random.nextInt(10000).toString().padLeft(4, '0')}',
      sku: item.$1,
      name: item.$2,
      category: item.$3,
      quantity: random.nextInt(500) + 50,
      unit: units[random.nextInt(units.length)],
      location: locations[random.nextInt(locations.length)],
      minStock: (random.nextInt(20) + 10).toDouble(),
      maxStock: (random.nextInt(300) + 200).toDouble(),
      lastUpdated: DateTime.now().subtract(Duration(days: random.nextInt(30))),
    );
  }).toList();
}

List<Movement> getMockMovements() {
  final movements = <Movement>[];
  final statuses = MovementStatus.values;
  final types = MovementType.values;
  final units = ['个', '箱', '包', '千克', '米'];
  final locations = [
    'A-01-01', 'A-01-02', 'A-02-01', 'B-01-01', 'B-01-02',
    'B-02-01', 'C-01-01', 'C-01-02', 'C-02-01', 'D-01-01'
  ];

  final items = [
    ('SKU001', '电阻器 10K'),
    ('SKU002', '电容器 100μF'),
    ('SKU003', '二极管 IN4007'),
    ('SKU004', 'M3螺丝'),
    ('SKU005', 'M4螺母'),
    ('SKU006', '弹簧垫圈'),
  ];

  for (int i = 0; i < 20; i++) {
    final item = items[random.nextInt(items.length)];
    final type = types[random.nextInt(types.length)];
    final status = statuses[random.nextInt(statuses.length)];
    
    movements.add(Movement(
      id: 'MOV${random.nextInt(10000).toString().padLeft(4, '0')}',
      type: type,
      status: status,
      itemId: 'INV${random.nextInt(1000).toString().padLeft(3, '0')}',
      itemName: item.$2,
      sku: item.$1,
      quantity: random.nextInt(200) + 10,
      unit: units[random.nextInt(units.length)],
      sourceLocation: type == MovementType.outbound 
          ? locations[random.nextInt(locations.length)] 
          : null,
      targetLocation: type == MovementType.inbound 
          ? locations[random.nextInt(locations.length)] 
          : (type == MovementType.adjustment ? locations[random.nextInt(locations.length)] : null),
      createdAt: DateTime.now().subtract(Duration(days: random.nextInt(60))),
      completedAt: status == MovementStatus.completed 
          ? DateTime.now().subtract(Duration(days: random.nextInt(30))) 
          : null,
      documentNumber: 'DOC${DateTime.now().year}${random.nextInt(10000).toString().padLeft(4, '0')}',
      remarks: random.nextBool() ? '正常流转' : null,
    ));
  }

  return movements;
}

User getMockUser() {
  return User(
    id: 'USR001',
    name: '张伟',
    phone: '13800138000',
    role: '仓库管理员',
    warehouse: '上海一号仓',
    createdAt: DateTime(2023, 1, 1),
  );
}
