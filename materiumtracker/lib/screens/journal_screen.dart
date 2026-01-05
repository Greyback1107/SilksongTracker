import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/enemy.dart';
import 'enemy_detail_screen.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({Key? key}) : super(key: key);

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  List<Enemy> _enemies = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadEnemies();
  }

  Future<void> _loadEnemies() async {
    try {
      debugPrint('📂 Intentando cargar JSON...');
      final jsonString =
      await rootBundle.loadString('assets/data/hunters_journal.json');

      debugPrint('📄 JSON cargado (${jsonString.length} chars)');
      final List data = json.decode(jsonString);

      debugPrint('🐞 Enemigos encontrados: ${data.length}');

      setState(() {
        _enemies = data.map((e) => Enemy.fromJson(e)).toList();
        _loading = false;
      });
    } catch (e, stack) {
      debugPrint('❌ ERROR cargando Journal');
      debugPrint(e.toString());
      debugPrint(stack.toString());

      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Text(
          'Error:\n$_error',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.red),
        ),
      );
    }

    if (_enemies.isEmpty) {
      return const Center(child: Text('No se encontraron enemigos'));
    }

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      itemCount: _enemies.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) {
        final enemy = _enemies[index];

        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => EnemyDetailScreen(enemy: enemy),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white12,
                width: 1,
              ),
            ),
            child: Column(
              children: [
                Expanded(
                  child: enemy.image != null
                      ? Image.network(
                    enemy.image!,
                    fit: BoxFit.contain,
                  )
                      : const Icon(Icons.help_outline, size: 48),
                ),
                const SizedBox(height: 6),
                Text(
                  enemy.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.4,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
