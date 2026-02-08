import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../models/mock_data.dart';

class UserProvider with ChangeNotifier {
  User? _user;

  UserProvider() {
    loadMockData();
  }

  User? get user => _user;

  void loadMockData() {
    _user = getMockUser();
    notifyListeners();
  }

  void updateUser({
    String? name,
    String? phone,
    String? role,
    String? warehouse,
  }) {
    if (_user != null) {
      _user = User(
        id: _user!.id,
        name: name ?? _user!.name,
        phone: phone ?? _user!.phone,
        role: role ?? _user!.role,
        warehouse: warehouse ?? _user!.warehouse,
        createdAt: _user!.createdAt,
      );
      notifyListeners();
    }
  }
}
