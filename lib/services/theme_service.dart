import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeService {
  static const String _themeKey = 'isDarkMode';
  
  final ValueNotifier<bool> isDarkMode = ValueNotifier<bool>(false);
  
  Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedTheme = prefs.getBool(_themeKey) ?? false;
      isDarkMode.value = savedTheme;
    } catch (e) {
      debugPrint('Error loading theme preference: $e');
      isDarkMode.value = false;
    }
  }
  
  Future<void> toggleTheme() async {
    try {
      isDarkMode.value = !isDarkMode.value;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_themeKey, isDarkMode.value);
    } catch (e) {
      debugPrint('Error saving theme preference: $e');
    }
  }
  
  ThemeMode get themeMode => isDarkMode.value ? ThemeMode.dark : ThemeMode.light;
  

}
