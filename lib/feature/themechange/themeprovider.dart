import 'package:flutter/material.dart';
class ThemeProvider with ChangeNotifier{
  var _themeMode=ThemeMode.light;
ThemeMode get thememode=>_themeMode;
void settheme(ThemeMode){
  _themeMode=ThemeMode;
  notifyListeners();

}
  bool _isDark = false;

  bool get isDark => _isDark;

  ThemeMode get themeMode => _isDark ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }

}