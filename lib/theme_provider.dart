import 'package:flutter/material.dart';
import 'package:track_me/dark.dart';
import 'package:track_me/light.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeData _themeData = lightMode;

  ThemeData get themeData => _themeData;

  bool get isDarkMode => _themeData == darkMode;

  set themeData(ThemeData themeData) {
    _themeData = themeData;
    notifyListeners();
  }

  void changeTheme() {
    if (_themeData == lightMode) {
      themeData = darkMode;
    }
    else{
      themeData = lightMode;
    }
  }
  
}