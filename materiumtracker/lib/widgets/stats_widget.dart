import 'package:flutter/material.dart';
import '../models/materium.dart';

class StatsWidget extends StatelessWidget {
  final List<Materium> materiumList;

  const StatsWidget({super.key, required this.materiumList});

  @override
  Widget build(BuildContext context) {
    final total = materiumList.length;
    final found = materiumList.where((item) => item.found).length;
    final progress = total > 0 ? (found / total * 100).round() : 0;

    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _StatItem(value: total.toString(), label: 'Total'),
            _StatItem(value: found.toString(), label: 'Encontrados'),
            _StatItem(value: '$progress%', label: 'Progreso'),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF4a148c),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}