import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MapProgressProvider with ChangeNotifier {
  Set<String> _foundMarkers = {};

  Set<String> get foundMarkers => _foundMarkers;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _foundMarkers = (prefs.getStringList('found_markers') ?? []).toSet();
    notifyListeners();
  }

  void toggle(String markerId) {
    if (_foundMarkers.contains(markerId)) {
      _foundMarkers.remove(markerId);
    } else {
      _foundMarkers.add(markerId);
    }
    _saveProgress();
    notifyListeners();
  }

  bool isFound(String markerId) {
    return _foundMarkers.contains(markerId);
  }

  Future<void> _saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('found_markers', _foundMarkers.toList());
  }
}