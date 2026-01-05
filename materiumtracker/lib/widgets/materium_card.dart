import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/materium.dart';

class MateriumCard extends StatelessWidget {
  final Materium materium;
  final ValueChanged<bool> onToggleFound;

  const MateriumCard({
    super.key,
    required this.materium,
    required this.onToggleFound,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          border: materium.found
              ? const Border(left: BorderSide(color: Colors.green, width: 4))
              : null,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  if (materium.image != null)
                    CachedNetworkImage(
                      imageUrl: materium.image!,
                      width: 60,
                      height: 60,
                      placeholder: (context, url) => Container(
                        width: 60,
                        height: 60,
                        color: Colors.grey[200],
                      ),
                      errorWidget: (context, url, error) => Container(
                        width: 60,
                        height: 60,
                        color: Colors.grey[200],
                        child: const Icon(Icons.error),
                      ),
                    ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      materium.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Detalles
              Text('Detalles: ${materium.details}'),
              const SizedBox(height: 8),
              Text('Cómo obtener: ${materium.howToGet}'),

              // Mapa
              if (materium.mapImage != null) ...[
                const SizedBox(height: 12),
                CachedNetworkImage(
                  imageUrl: materium.mapImage!,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    height: 150,
                    color: Colors.grey[200],
                  ),
                  errorWidget: (context, url, error) => Container(
                    height: 150,
                    color: Colors.grey[200],
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.map),
                        Text('Mapa no disponible'),
                      ],
                    ),
                  ),
                ),
              ],

              // Checkbox
              const SizedBox(height: 12),
              Row(
                children: [
                  Checkbox(
                    value: materium.found,
                    onChanged: (value) => onToggleFound(value ?? false),
                  ),
                  Text(materium.found ? 'Encontrado' : 'Marcar como encontrado'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}