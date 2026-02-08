import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider with ChangeNotifier {
  final SharedPreferences prefs;
  
  ThemeProvider(this.prefs) {
    _loadSettings();
  }

  bool _isIndustrialTheme = true;
  ThemeMode _themeMode = ThemeMode.light;

  bool get isIndustrialTheme => _isIndustrialTheme;
  ThemeMode get themeMode => _themeMode;

  Future<void> _loadSettings() async {
    _isIndustrialTheme = prefs.getBool('isIndustrialTheme') ?? true;
    _themeMode = ThemeMode.values[prefs.getInt('themeMode') ?? 0];
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _isIndustrialTheme = !_isIndustrialTheme;
    await prefs.setBool('isIndustrialTheme', _isIndustrialTheme);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await prefs.setInt('themeMode', mode.index);
    notifyListeners();
  }
}
