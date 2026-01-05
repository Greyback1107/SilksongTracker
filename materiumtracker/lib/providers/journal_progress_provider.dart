import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class JournalProgressProvider extends ChangeNotifier {
  final Set<String> _defeated = {};

  bool isDefeated(String name) => _defeated.contains(name);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _defeated.addAll(prefs.getStringList('journal_defeated') ?? []);
    notifyListeners();
  }

  Future<void> toggle(String name) async {
    final prefs = await SharedPreferences.getInstance();

    if (_defeated.contains(name)) {
      _defeated.remove(name);
    } else {
      _defeated.add(name);
    }

    await prefs.setStringList('journal_defeated', _defeated.toList());
    notifyListeners();
  }
}
