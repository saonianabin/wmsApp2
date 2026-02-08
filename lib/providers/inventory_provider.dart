import 'package:flutter/foundation.dart';
import '../models/inventory_item.dart';
import '../models/mock_data.dart';

class InventoryProvider with ChangeNotifier {
  List<InventoryItem> _items = [];
  List<InventoryItem> _filteredItems = [];
  String _searchQuery = '';

  InventoryProvider() {
    loadMockData();
  }

  List<InventoryItem> get items => _filteredItems.isEmpty ? _items : _filteredItems;
  List<InventoryItem> get allItems => _items;
  String get searchQuery => _searchQuery;

  void loadMockData() {
    _items = getMockInventoryItems();
    _filteredItems = _items;
    notifyListeners();
  }

  void searchItems(String query) {
    _searchQuery = query.toLowerCase();
    if (_searchQuery.isEmpty) {
      _filteredItems = _items;
    } else {
      _filteredItems = _items.where((item) {
        return item.sku.toLowerCase().contains(_searchQuery) ||
               item.name.toLowerCase().contains(_searchQuery) ||
               item.location.toLowerCase().contains(_searchQuery);
      }).toList();
    }
    notifyListeners();
  }

  List<InventoryItem> getLowStockItems() {
    return _items.where((item) => item.isLowStock).toList();
  }

  List<InventoryItem> getOverStockItems() {
    return _items.where((item) => item.isOverStock).toList();
  }

  Map<String, int> getCategoryStats() {
    final stats = <String, int>{};
    for (final item in _items) {
      stats[item.category] = (stats[item.category] ?? 0) + item.quantity;
    }
    return stats;
  }

  int getTotalQuantity() {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  InventoryItem? getItemById(String id) {
    try {
      return _items.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }

  void updateQuantity(String id, int newQuantity) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      final oldItem = _items[index];
      _items[index] = InventoryItem(
        id: oldItem.id,
        sku: oldItem.sku,
        name: oldItem.name,
        category: oldItem.category,
        quantity: newQuantity,
        unit: oldItem.unit,
        location: oldItem.location,
        minStock: oldItem.minStock,
        maxStock: oldItem.maxStock,
        lastUpdated: DateTime.now(),
      );
      searchItems(_searchQuery);
      notifyListeners();
    }
  }
}
