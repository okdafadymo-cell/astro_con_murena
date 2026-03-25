import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageService extends ChangeNotifier {
  static const String _key = 'language_code';

  Locale? _currentLocale;

  Locale? get currentLocale => _currentLocale;

  Future<void> loadSavedLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final code = prefs.getString(_key) ?? 'it';
      _currentLocale = Locale(code);
      notifyListeners();
    } catch (e) {
      debugPrint('Load language error: $e');
      _currentLocale = const Locale('it');
      notifyListeners();
    }
  }

  Future<void> changeLanguage(String code) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, code);
      _currentLocale = Locale(code);
      notifyListeners();
    } catch (e) {
      debugPrint('Change language error: $e');
    }
  }
}

