import 'package:flutter/material.dart';

enum AppLanguage { en, es }

class LanguageProvider extends ChangeNotifier {
  AppLanguage current = AppLanguage.en;

  void toggle() {
    current =
    current == AppLanguage.en ? AppLanguage.es : AppLanguage.en;
    notifyListeners();
  }

  String get code => current.name;
}
