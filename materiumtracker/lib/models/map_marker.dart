// lib/models/map_marker.dart

enum MarkerCategory {
  MaskShard,
  VesselFragment,
  Grub,
  // Añade otras categorías que tengas en tu GeoJSON
  StagStation,
  Boss,
  // etc.
}

class MapMarker {
  final String id;
  final String name;
  final MarkerCategory category;
  final double x; // Coordenada X (longitud)
  final double y; // Coordenada Y (latitud)
  final String? description;

  const MapMarker({
    required this.id,
    required this.name,
    required this.category,
    required this.x,
    required this.y,
    this.description,
  });

  // Factory para crear un marcador desde una feature de GeoJSON
  factory MapMarker.fromGeoJsonFeature(Map<String, dynamic> feature) {
    final properties = feature['properties'] as Map<String, dynamic>;
    final geometry = feature['geometry'] as Map<String, dynamic>;
    final coordinates = geometry['coordinates'] as List<dynamic>;

    // Función auxiliar para parsear la categoría desde el String
    MarkerCategory _parseCategory(String categoryString) {
      switch (categoryString) {
        case 'Mask Shard': // Ajusta a los nombres exactos de tu GeoJSON
          return MarkerCategory.MaskShard;
        case 'Vessel Fragment':
          return MarkerCategory.VesselFragment;
        case 'Grub':
          return MarkerCategory.Grub;
        case 'Stag Station':
          return MarkerCategory.StagStation;
        case 'Boss':
          return MarkerCategory.Boss;
        default:
        // Si no la encuentra, puedes devolver una categoría por defecto o lanzar error
        // Por ahora, asumimos que Grub es un buen default si algo falla.
          return MarkerCategory.Grub;
      }
    }

    return MapMarker(
      // Asumimos que el 'name' puede funcionar como ID único. Si no, necesitarás un campo 'id'.
      id: properties['name'] as String,
      name: properties['name'] as String,
      category: _parseCategory(properties['category'] as String),
      x: coordinates[0] as double, // Longitud
      y: coordinates[1] as double, // Latitud
      description: properties['description'] as String?,
    );
  }
}