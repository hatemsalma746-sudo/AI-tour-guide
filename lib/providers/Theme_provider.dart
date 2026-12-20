
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode themeMode;

  ThemeProvider(this.themeMode);

  bool get isDark => themeMode == ThemeMode.dark;

  Future<void> changeTheme(ThemeMode mode) async {
    themeMode = mode;

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('themeMode', mode.name);

    notifyListeners();
  }
}
