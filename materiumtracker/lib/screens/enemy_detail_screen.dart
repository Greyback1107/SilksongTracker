import 'package:flutter/material.dart';
import '../models/enemy.dart';

class EnemyDetailScreen extends StatelessWidget {
  final Enemy enemy;

  const EnemyDetailScreen({Key? key, required this.enemy}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(enemy.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (enemy.image != null)
              Center(
                child: Image.network(enemy.image!),
              ),
            const SizedBox(height: 16),
            Text(
              enemy.description,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            if (enemy.location_text.isNotEmpty) ...[
              const Text(
                'Locations',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(enemy.location_text),
            ],
            const SizedBox(height: 16),
            for (final img in enemy.location_images)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Image.network(
                  img,
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
