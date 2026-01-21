import 'package:flutter/material.dart';
import 'themes.dart';

enum AppThemes { light, dark, turquoise }

class ThemesNotifier extends ChangeNotifier {
  AppThemes _current = AppThemes.light;

  AppThemes get current => _current;

  ThemeData get currentTheme {
    switch (_current) {
      case AppThemes.dark:
        return AppTheme.darkTheme;
      case AppThemes.turquoise:
        return AppTheme.lightTheme.copyWith(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        );
      case AppThemes.light:
      default:
        return AppTheme.lightTheme;
    }
  }

  void changeTheme(AppThemes theme) {
    _current = theme;
    notifyListeners();
  }
}
