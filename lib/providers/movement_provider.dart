import 'package:flutter/foundation.dart';
import '../models/movement.dart';
import '../models/mock_data.dart';

class MovementProvider with ChangeNotifier {
  List<Movement> _movements = [];

  MovementProvider() {
    loadMockData();
  }

  List<Movement> get movements => _movements;

  void loadMockData() {
    _movements = getMockMovements();
    notifyListeners();
  }

  List<Movement> getMovementsByType(MovementType type) {
    return _movements.where((m) => m.type == type).toList();
  }

  List<Movement> getPendingMovements() {
    return _movements.where((m) => m.status == MovementStatus.pending).toList();
  }

  List<Movement> getCompletedMovements() {
    return _movements.where((m) => m.status == MovementStatus.completed).toList();
  }

  Movement? getMovementById(String id) {
    try {
      return _movements.firstWhere((m) => m.id == id);
    } catch (e) {
      return null;
    }
  }

  void addMovement(Movement movement) {
    _movements.insert(0, movement);
    notifyListeners();
  }

  void updateMovementStatus(String id, MovementStatus newStatus) {
    final index = _movements.indexWhere((m) => m.id == id);
    if (index != -1) {
      final oldMovement = _movements[index];
      _movements[index] = Movement(
        id: oldMovement.id,
        type: oldMovement.type,
        status: newStatus,
        itemId: oldMovement.itemId,
        itemName: oldMovement.itemName,
        sku: oldMovement.sku,
        quantity: oldMovement.quantity,
        unit: oldMovement.unit,
        sourceLocation: oldMovement.sourceLocation,
        targetLocation: oldMovement.targetLocation,
        createdAt: oldMovement.createdAt,
        completedAt: newStatus == MovementStatus.completed ? DateTime.now() : oldMovement.completedAt,
        documentNumber: oldMovement.documentNumber,
        remarks: oldMovement.remarks,
      );
      notifyListeners();
    }
  }

  void cancelMovement(String id) {
    updateMovementStatus(id, MovementStatus.cancelled);
  }

  void completeMovement(String id) {
    updateMovementStatus(id, MovementStatus.completed);
  }

  Map<String, int> getMovementStats() {
    final stats = <String, int>{
      'pending': 0,
      'processing': 0,
      'completed': 0,
      'cancelled': 0,
    };

    for (final movement in _movements) {
      switch (movement.status) {
        case MovementStatus.pending:
          stats['pending'] = (stats['pending'] ?? 0) + 1;
          break;
        case MovementStatus.processing:
          stats['processing'] = (stats['processing'] ?? 0) + 1;
          break;
        case MovementStatus.completed:
          stats['completed'] = (stats['completed'] ?? 0) + 1;
          break;
        case MovementStatus.cancelled:
          stats['cancelled'] = (stats['cancelled'] ?? 0) + 1;
          break;
      }
    }

    return stats;
  }
}
