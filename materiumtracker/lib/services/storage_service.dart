import 'dart:convert'; // ¡AGREGAR ESTA LÍNEA!
import 'package:shared_preferences/shared_preferences.dart';
import '../models/materium.dart';

class StorageService {
  static const String _materiumKey = 'materium_state';

  static Future<void> saveMateriumState(List<Materium> materiumList) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = materiumList.map((materium) => materium.toJson()).toList();
    await prefs.setString(_materiumKey, json.encode(jsonList));
  }

  static Future<List<Materium>> loadMateriumState() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_materiumKey);

    if (jsonString != null) {
      try {
        final jsonList = json.decode(jsonString) as List;
        return jsonList.map((json) => Materium.fromJson(json)).toList();
      } catch (e) {
        print('Error loading saved state: $e');
      }
    }

    return [];
  }

  static Future<void> clearMateriumState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_materiumKey);
  }
}