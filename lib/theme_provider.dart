import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  String _colorName = 'Bleu';

  ThemeMode get themeMode => _themeMode;
  String get colorName => _colorName;

  void setThemeMode(String mode) {
    switch (mode) {
      case 'Clair':
        _themeMode = ThemeMode.light;
        break;
      case 'Sombre':
        _themeMode = ThemeMode.dark;
        break;
      default:
        _themeMode = ThemeMode.system;
    }
    notifyListeners();
  }

  void setColor(String color) {
    _colorName = color;
    notifyListeners();
  }

  Color get primaryColor {
    switch (_colorName) {
      case 'Vert':
        return Colors.green;
      case 'Bleu':
        return Colors.blue;
      case 'Doré':
        return const Color(0xFFFFD700);
      case 'Vert foncé':
        return const Color(0xFF006400);
      case 'Bleu foncé':
        return const Color(0xFF003366);
      default:
        return Colors.blue;
    }
  }
}
