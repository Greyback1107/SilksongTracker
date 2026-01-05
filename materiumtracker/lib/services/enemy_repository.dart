import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/enemy.dart';

class EnemyRepository {
  /// Carga enemigos desde assets/hunters_journal.json
  static Future<List<Enemy>> loadEnemies() async {
    final jsonStr = await rootBundle.loadString(
      'assets/hunters_journal.json',
    );

    final List data = json.decode(jsonStr);
    return data.map((e) => Enemy.fromJson(e)).toList();
  }
}
