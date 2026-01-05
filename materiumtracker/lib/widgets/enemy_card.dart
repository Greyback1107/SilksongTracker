import 'package:flutter/material.dart';
import '../models/enemy.dart';

class EnemyCard extends StatelessWidget {
  final Enemy enemy;
  final bool defeated;
  final VoidCallback onTap;
  final VoidCallback onToggleDefeated;

  const EnemyCard({
    super.key,
    required this.enemy,
    required this.defeated,
    required this.onTap,
    required this.onToggleDefeated,
  });

  @override
  Widget build(BuildContext context) {
    final imageWidget = enemy.image != null
        ? Image.network(
      enemy.image!,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) =>
      const Icon(Icons.bug_report, size: 48, color: Colors.white),
    )
        : const Icon(Icons.bug_report, size: 48, color: Colors.white);

    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: Colors.black,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Center(
              child: ColorFiltered(
                colorFilter: defeated
                    ? const ColorFilter.mode(
                  Colors.black54,
                  BlendMode.darken,
                )
                    : const ColorFilter.mode(
                  Colors.transparent,
                  BlendMode.dst,
                ),
                child: imageWidget,
              ),
            ),

            // Nombre
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(6),
                color: Colors.black87,
                child: Text(
                  enemy.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Botón derrotado
            Positioned(
              top: 6,
              right: 6,
              child: GestureDetector(
                onTap: onToggleDefeated,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, anim) =>
                      ScaleTransition(scale: anim, child: child),
                  child: Icon(
                    defeated
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    key: ValueKey(defeated),
                    color:
                    defeated ? Colors.greenAccent : Colors.white70,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
