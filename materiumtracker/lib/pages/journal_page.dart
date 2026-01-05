GridView.builder(
itemCount: enemies.length,
gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
crossAxisCount: 2,
childAspectRatio: 0.72,
),
itemBuilder: (_, i) => EnemyCard(enemy: enemies[i]),
);
