import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  String _colorName = 'Bleu';

  ThemeMode get themeMode => _themeMode;
  String get colorName => _colorName;

  // Ajout de la propriété isDarkMode
  bool get isDarkMode {
    if (_themeMode == ThemeMode.system) {
      // Utiliser le thème système par défaut
      return WidgetsBinding.instance.platformDispatcher.platformBrightness ==
          Brightness.dark;
    }
    return _themeMode == ThemeMode.dark;
  }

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
      case 'Bleu':
        return Colors.blue;
      case 'Vert':
        return Colors.green;
      case 'Vert foncé':
        return const Color(0xFF006400);
      case 'Bleu foncé':
        return const Color(0xFF003366);
      case 'Violet':
        return Colors.purple;
      case 'Violet foncé':
        return const Color(0xFF4A148C);
      case 'Rose':
        return Colors.pink;
      case 'Rose foncé':
        return const Color(0xFFC2185B);
      default:
        return Colors.blue;
    }
  }
}
